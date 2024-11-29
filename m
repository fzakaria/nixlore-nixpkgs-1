From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/41] nixos-rebuild-ng: add {BuildAttr,Flake}.to_attr()
Date: Fri, 29 Nov 2024 20:14:05 +0000
Message-ID: <360215.patch.359d34153590@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/359d3415359066c2200013cde0ee672c8ac7a569
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/models.py               |  6 ++++++
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  8 ++++----
 .../nixos-rebuild-ng/src/tests/test_models.py | 19 +++++++++++++++++++
 3 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index ffd8c5bde454..47ce0f5ca91d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -48,6 +48,9 @@ class BuildAttr:
     path: str | Path
     attr: str | None
 
+    def to_attr(self, *attrs: str) -> str:
+        return f"{self.attr + '.' if self.attr else ''}{".".join(attrs)}"
+
     @classmethod
     def from_arg(cls, attr: str | None, file: str | None) -> Self:
         if not (attr or file):
@@ -61,6 +64,9 @@ class Flake:
     attr: str
     _re: ClassVar = re.compile(r"^(?P<path>[^\#]*)\#?(?P<attr>[^\#\"]*)$")
 
+    def to_attr(self, *attrs: str) -> str:
+        return f"{self}.{".".join(attrs)}"
+
     @override
     def __str__(self) -> str:
         return f"{self.path}#{self.attr}"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index a48dc18d9bf2..7a42645d904b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -261,7 +261,7 @@ def nixos_build(
         "nix-build",
         build_attr.path,
         "--attr",
-        f"{build_attr.attr + '.' if build_attr.attr else ''}config.system.build.{attr}",
+        build_attr.to_attr("config", "system", "build", attr),
         *dict_to_flags(build_flags),
     ]
     r = run_wrapper(run_args, stdout=PIPE)
@@ -282,7 +282,7 @@ def nixos_build_flake(
         *FLAKE_FLAGS,
         "build",
         "--print-out-paths",
-        f"{flake}.config.system.build.{attr}",
+        flake.to_attr("config", "system", "build", attr),
         *dict_to_flags(flake_build_flags),
     ]
     r = run_wrapper(run_args, stdout=PIPE)
@@ -303,7 +303,7 @@ def nixos_remote_build(
             "--raw",
             build_attr.path,
             "--attr",
-            f"{build_attr.attr + '.' if build_attr.attr else ''}config.system.build.{attr}",
+            build_attr.to_attr("config", "system", "build", attr),
             *dict_to_flags(instantiate_flags or {}),
         ],
         stdout=PIPE,
@@ -332,7 +332,7 @@ def nixos_remote_build_flake(
             *FLAKE_FLAGS,
             "eval",
             "--raw",
-            f"{flake}.config.system.build.{attr}.drvPath",
+            flake.to_attr("config", "system", "build", attr, "drvPath"),
             *dict_to_flags(flake_build_flags or {}),
         ],
         stdout=PIPE,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index baeb5977b84f..4da2d6ed7356 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -20,6 +20,16 @@ def test_build_attr_from_arg() -> None:
     assert m.BuildAttr.from_arg(None, "file.nix") == m.BuildAttr(Path("file.nix"), None)
 
 
+def test_build_attr_to_attr() -> None:
+    assert (
+        m.BuildAttr("<nixpkgs/nixos>", None).to_attr("attr1", "attr2") == "attr1.attr2"
+    )
+    assert (
+        m.BuildAttr("<nixpkgs/nixos>", "preAttr").to_attr("attr1", "attr2")
+        == "preAttr.attr1.attr2"
+    )
+
+
 def test_flake_parse() -> None:
     assert m.Flake.parse("/path/to/flake#attr") == m.Flake(
         Path("/path/to/flake"), "nixosConfigurations.attr"
@@ -35,6 +45,15 @@ def test_flake_parse() -> None:
     assert m.Flake.parse(".") == m.Flake(Path("."), "nixosConfigurations.default")
 
 
+def test_flake_to_attr() -> None:
+    assert (
+        m.Flake(Path("/path/to/flake"), "nixosConfigurations.preAttr").to_attr(
+            "attr1", "attr2"
+        )
+        == "/path/to/flake#nixosConfigurations.preAttr.attr1.attr2"
+    )
+
+
 @patch(get_qualified_name(platform.node), autospec=True)
 def test_flake_from_arg(mock_node: Any) -> None:
     mock_node.return_value = "hostname"
