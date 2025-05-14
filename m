From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squirreldisk: Fix displaying of results
Date: Wed, 14 May 2025 12:59:33 +0000
Message-ID: <407014.patch.8ec30aa9e559@nixpkgs.nixlore.dev>
In-Reply-To: <407014@nixpkgs.nixlore.dev>
References: <407014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407014/commits/8ec30aa9e559255b7a2dfc22c17e3f89956d8f30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the squirreldisk package is broken - it scans the directory,
but does not display the results correctly (i.e., no graph and no file
sizes are displayed).
The reason is that parallel-disk-usage from nixpkgs has been updated to
a version that does not work with squirreldisk anymore (i.e. changed
JSON output format).
This commit adds a patch that updates the frontend code to work with
pdu's new JSON output format.

(cherry picked from commit a7a3f8fab83633288ead80127d370d2dd89c155a)
---
 pkgs/by-name/sq/squirreldisk/package.nix      |  6 ++
 .../squirreldisk/update-pdu-json-format.patch | 77 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/sq/squirreldisk/update-pdu-json-format.patch

diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
index d4bd788a6b02..6cd160ddfa07 100644
--- a/pkgs/by-name/sq/squirreldisk/package.nix
+++ b/pkgs/by-name/sq/squirreldisk/package.nix
@@ -38,6 +38,12 @@ let
     '';
     distPhase = "true";
     dontInstall = true;
+
+    patches = [
+      # Update field names to work with pdu versions >=0.10.0
+      # https://github.com/adileo/squirreldisk/pull/47
+      ./update-pdu-json-format.patch
+    ];
   };
 in
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/sq/squirreldisk/update-pdu-json-format.patch b/pkgs/by-name/sq/squirreldisk/update-pdu-json-format.patch
new file mode 100644
index 000000000000..88e168d576b5
--- /dev/null
+++ b/pkgs/by-name/sq/squirreldisk/update-pdu-json-format.patch
@@ -0,0 +1,77 @@
+diff --git a/src/components/FileLine.tsx b/src/components/FileLine.tsx
+index e55f3bd..bd722d7 100644
+--- a/src/components/FileLine.tsx
++++ b/src/components/FileLine.tsx
+@@ -65,7 +65,7 @@ export const FileLine = ({
+             {/* {JSON.stringify(item.data)} */}
+             {item &&
+               item.data &&
+-              (item.data.data / mul / mul / mul).toFixed(2)}{" "}
++              (item.data.size / mul / mul / mul).toFixed(2)}{" "}
+             GB
+           </div>
+         </div>
+diff --git a/src/d3chart.ts b/src/d3chart.ts
+index 855886b..d85c682 100644
+--- a/src/d3chart.ts
++++ b/src/d3chart.ts
+@@ -191,7 +191,7 @@ const updateData = (
+           isDirectory: false,
+           name: "Smaller Items",
+           value: item.value || 0,
+-          data: item.value || 0,
++          size: item.value || 0,
+           children: [],
+         };
+         accumulator = d3.hierarchy(v) as D3HierarchyDiskItem;
+@@ -248,7 +248,7 @@ const updateData = (
+               .ancestors()
+               .map((d) => d.data.name)
+               .reverse()
+-              .join("/")}\n${((d.data.data || 0) / mul / mul / mul).toFixed(
++              .join("/")}\n${((d.data.size || 0) / mul / mul / mul).toFixed(
+               2
+             )} GB`
+         );
+diff --git a/src/index.d.ts b/src/index.d.ts
+index daa7233..81b5243 100644
+--- a/src/index.d.ts
++++ b/src/index.d.ts
+@@ -5,7 +5,7 @@ interface DiskItem {
+   id: string;
+   name: string;
+   value: number;
+-  data: number;
++  size: number;
+   isDirectory: boolean;
+   children: Array<DiskItem>;
+ }
+diff --git a/src/pruneData.ts b/src/pruneData.ts
+index 37e70d8..040e227 100644
+--- a/src/pruneData.ts
++++ b/src/pruneData.ts
+@@ -18,7 +18,7 @@ export const itemMap = (obj: any, parent: any = null) => {
+     //recursive call to scan property
+     if (obj["children"].length > 0) {
+       obj.isDirectory = true;
+-      obj.value = obj.data;
++      obj.value = obj.size;
+       obj["children"].forEach((element: any) => {
+         itemMap(element, obj);
+       });
+@@ -31,13 +31,13 @@ const partition = (data: DiskItem) => {
+   const hierarchy = d3
+     .hierarchy(data)
+     .sum(function (d) {
+-      return !d.children || d.children.length === 0 ? d.data : 0;
++      return !d.children || d.children.length === 0 ? d.size : 0;
+     })
+ 
+     // .sum(d => d.value)
+     // .sum((d: DiskItem) => (d.children ? d.data : d.data))
+     // .sum(d => d.data ? 0 : d.value)
+-    .sort((a: any, b: any) => (b.data || 0) - (a.data || 0));
++    .sort((a: any, b: any) => (b.size || 0) - (a.size || 0));
+   // debugger;
+   const partition = d3
+     .partition<DiskItem>()
