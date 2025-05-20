From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] fixup! fix toc in included_thing
Date: Tue, 20 May 2025 14:26:19 +0000
Message-ID: <409083.patch.ecbc9f4944e4@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/ecbc9f4944e429367323289ace37726284f6c122
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-render-docs/src/nixos_render_docs/manual.py        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index e3eaaae02a14..77b636351e94 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -538,7 +538,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         if split_pages:
             in_dir = self._in_dir
             for included, path in fragments:
-                toc = TocEntry.of(fragments[0][0][0])
+                toc = TocEntry.of(included[0])
                 assert Path(path).is_relative_to(Path(in_dir)), f"path = {path}, in_dir = {in_dir}"
                 sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html")
 
