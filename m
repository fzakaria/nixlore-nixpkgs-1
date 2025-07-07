From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalonia: 11.0.11 -> 11.3.2
Date: Mon, 07 Jul 2025 01:49:31 +0000
Message-ID: <423073.patch.87f2eb609a88@nixpkgs.nixlore.dev>
In-Reply-To: <423073@nixpkgs.nixlore.dev>
References: <423073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423073/commits/87f2eb609a88bf91ffdf22b4ed52b2074df51fb8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...files-for-unicode-character-database.patch |  35 +-
 .../0002-disable-parallel-compile.patch       |   8 +-
 pkgs/by-name/av/avalonia/deps.json            | 971 ++++++++++++------
 pkgs/by-name/av/avalonia/npm-deps.nix         |   2 +-
 pkgs/by-name/av/avalonia/package.nix          |  20 +-
 5 files changed, 675 insertions(+), 361 deletions(-)

diff --git a/pkgs/by-name/av/avalonia/0001-use-files-for-unicode-character-database.patch b/pkgs/by-name/av/avalonia/0001-use-files-for-unicode-character-database.patch
index 5d0ecef4a44b..12947bfe2aeb 100644
--- a/pkgs/by-name/av/avalonia/0001-use-files-for-unicode-character-database.patch
+++ b/pkgs/by-name/av/avalonia/0001-use-files-for-unicode-character-database.patch
@@ -1,4 +1,4 @@
-From f4c599a48d153d15ccb1879ff511617c8e310515 Mon Sep 17 00:00:00 2001
+From 8682dcc3fd46658a9d11b4370ca76881efc69c07 Mon Sep 17 00:00:00 2001
 From: David McFarland <corngood@gmail.com>
 Date: Sat, 10 Aug 2024 23:14:12 -0300
 Subject: [PATCH 1/2] use files for unicode character database
@@ -8,13 +8,13 @@ Subject: [PATCH 1/2] use files for unicode character database
  .../TextFormatting/BiDiTestDataGenerator.cs   |  1 -
  .../GraphemeBreakClassTrieGenerator.cs        |  1 -
  .../GraphemeBreakTestDataGenerator.cs         |  1 -
- .../LineBreakEnumuratorTests.cs               |  1 -
+ .../LineBreakEnumeratorTests.cs               |  1 -
  .../TextFormatting/UnicodeDataGenerator.cs    | 28 +++++++++++++++++--
  .../TextFormatting/UnicodeEnumsGenerator.cs   |  1 -
  7 files changed, 26 insertions(+), 8 deletions(-)
 
 diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiClassTestDataGenerator.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiClassTestDataGenerator.cs
-index f6b01d737..bc7278ef8 100644
+index d944a6cf5..9ddf500c1 100644
 --- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiClassTestDataGenerator.cs
 +++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiClassTestDataGenerator.cs
 @@ -3,7 +3,6 @@
@@ -26,7 +26,7 @@ index f6b01d737..bc7278ef8 100644
  
  namespace Avalonia.Visuals.UnitTests.Media.TextFormatting
 diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiTestDataGenerator.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiTestDataGenerator.cs
-index 28d37130a..5e26edf49 100644
+index bdaa8274e..e41f0b08e 100644
 --- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiTestDataGenerator.cs
 +++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/BiDiTestDataGenerator.cs
 @@ -3,7 +3,6 @@
@@ -50,7 +50,7 @@ index 1a8d41caa..185b6ea62 100644
  using Avalonia.Media.TextFormatting.Unicode;
  
 diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/GraphemeBreakTestDataGenerator.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/GraphemeBreakTestDataGenerator.cs
-index 029f8e236..44c2aaf6a 100644
+index 891c70b7d..a04eb8b41 100644
 --- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/GraphemeBreakTestDataGenerator.cs
 +++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/GraphemeBreakTestDataGenerator.cs
 @@ -3,7 +3,6 @@
@@ -58,26 +58,26 @@ index 029f8e236..44c2aaf6a 100644
  using System.IO;
  using System.Linq;
 -using System.Net.Http;
+ using System.Runtime.InteropServices;
+ using System.Text;
  using Avalonia.Base.UnitTests.Media.TextFormatting;
- 
- namespace Avalonia.Visuals.UnitTests.Media.TextFormatting
-diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumuratorTests.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumuratorTests.cs
-index 3db9a32b6..b8df1f446 100644
---- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumuratorTests.cs
-+++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumuratorTests.cs
+diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumeratorTests.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumeratorTests.cs
+index 38df949d1..cb050d5f4 100644
+--- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumeratorTests.cs
++++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/LineBreakEnumeratorTests.cs
 @@ -3,7 +3,6 @@
  using System.Collections.Generic;
  using System.IO;
  using System.Linq;
 -using System.Net.Http;
- using Avalonia.Media.TextFormatting;
  using Avalonia.Media.TextFormatting.Unicode;
  using Xunit;
+ using Xunit.Abstractions;
 diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeDataGenerator.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeDataGenerator.cs
-index f05a1e574..7e698ae0a 100644
+index 3a0255f56..557ff6ea8 100644
 --- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeDataGenerator.cs
 +++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeDataGenerator.cs
-@@ -1,16 +1,40 @@
+@@ -1,15 +1,39 @@
  ﻿using System;
  using System.Collections.Generic;
  using System.IO;
@@ -85,7 +85,6 @@ index f05a1e574..7e698ae0a 100644
  using System.Text.RegularExpressions;
 +using System.Threading.Tasks;
  using Avalonia.Media.TextFormatting.Unicode;
- using Xunit;
  
  namespace Avalonia.Base.UnitTests.Media.TextFormatting
  {
@@ -115,13 +114,13 @@ index f05a1e574..7e698ae0a 100644
 +
      internal static class UnicodeDataGenerator
      {
--        public const string Ucd = "https://www.unicode.org/Public/15.0.0/ucd/";
+-        public const string Ucd = "https://www.unicode.org/Public/16.0.0/ucd/";
 +        public static readonly string Ucd = Environment.GetEnvironmentVariable("UNICODE_CHARACTER_DATABASE");
  
          public static UnicodeTrie GenerateBiDiTrie(out BiDiDataEntries biDiDataEntries, out Dictionary<int, BiDiDataItem> biDiData)
          {
 diff --git a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeEnumsGenerator.cs b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeEnumsGenerator.cs
-index 110e57cbd..7073ea508 100644
+index 74fe70978..b82808ffc 100644
 --- a/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeEnumsGenerator.cs
 +++ b/tests/Avalonia.Base.UnitTests/Media/TextFormatting/UnicodeEnumsGenerator.cs
 @@ -2,7 +2,6 @@
@@ -133,5 +132,5 @@ index 110e57cbd..7073ea508 100644
  namespace Avalonia.Base.UnitTests.Media.TextFormatting
  {
 -- 
-2.42.2
+2.49.0
 
diff --git a/pkgs/by-name/av/avalonia/0002-disable-parallel-compile.patch b/pkgs/by-name/av/avalonia/0002-disable-parallel-compile.patch
index b1e3b8724ca5..1d23b8e64759 100644
--- a/pkgs/by-name/av/avalonia/0002-disable-parallel-compile.patch
+++ b/pkgs/by-name/av/avalonia/0002-disable-parallel-compile.patch
@@ -1,4 +1,4 @@
-From 9ba51df4258d0dc2fe72d4f621d29073eeadc011 Mon Sep 17 00:00:00 2001
+From c26ab243c8ab9383d05e1be974090d462b12d3cb Mon Sep 17 00:00:00 2001
 From: David McFarland <corngood@gmail.com>
 Date: Sun, 11 Aug 2024 00:03:36 -0300
 Subject: [PATCH 2/2] disable parallel compile
@@ -8,10 +8,10 @@ Subject: [PATCH 2/2] disable parallel compile
  1 file changed, 9 insertions(+), 1 deletion(-)
 
 diff --git a/nukebuild/Build.cs b/nukebuild/Build.cs
-index e3d5139bf..ce50db574 100644
+index c6942e430..137f0710d 100644
 --- a/nukebuild/Build.cs
 +++ b/nukebuild/Build.cs
-@@ -136,12 +136,20 @@ DotNetConfigHelper ApplySettingCore(DotNetConfigHelper c)
+@@ -145,12 +145,20 @@ DotNetTestSettings ApplySetting(DotNetTestSettings c, Configure<DotNetTestSettin
              ProcessTasks.StartProcess("xcodebuild", args).AssertZeroExitCode();
          });
  
@@ -34,5 +34,5 @@ index e3d5139bf..ce50db574 100644
              );
          });
 -- 
-2.42.2
+2.49.0
 
diff --git a/pkgs/by-name/av/avalonia/deps.json b/pkgs/by-name/av/avalonia/deps.json
index f6fcb35d830a..7dc3a8b6e767 100644
--- a/pkgs/by-name/av/avalonia/deps.json
+++ b/pkgs/by-name/av/avalonia/deps.json
@@ -4,10 +4,15 @@
     "version": "4.4.0",
     "hash": "sha256-VEeAYpA48ULM0eQU9Iu47sxQYGTmhcKjGUepTb5OZvA="
   },
+  {
+    "pname": "AtkSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-NgdWbXToBHhEVbvPrFcwXeit5iaqbBmNPQiC0jPKlnQ="
+  },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.0.2023020321",
-    "hash": "sha256-TWop9cvak6cMv2vrA/GlpuYBxS8Fuj5UmupGIV7Q5Ks="
+    "version": "2.1.25547.20250602",
+    "hash": "sha256-LE/lENAHptmz6t3T/AoJwnhpda+xs7PqriNGzdcfg8M="
   },
   {
     "pname": "BenchmarkDotNet",
@@ -19,6 +24,11 @@
     "version": "0.13.4",
     "hash": "sha256-SB+g4+oTkFdmISiW2u/Q+rU3s7VFxyCZZC0gsRrT75A="
   },
+  {
+    "pname": "CairoSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-ycdgmQyQ1uSshI/9uMaqn5OBxRF8RADf4Tn/TptE2BU="
+  },
   {
     "pname": "Castle.Core",
     "version": "4.3.1",
@@ -34,6 +44,11 @@
     "version": "2.4.3",
     "hash": "sha256-pTyYP26uXXLe6ejCb/yVYpb23ad/Dkl2Ka8NWwQeiqk="
   },
+  {
+    "pname": "dotnet-ilrepack",
+    "version": "1.0.0",
+    "hash": "sha256-fq6f/wNSJFNmpAoTVrBgXI5fkpghWa4qpzKoQiaMshE="
+  },
   {
     "pname": "DotNet.Bundle",
     "version": "0.9.13",
@@ -51,43 +66,63 @@
   },
   {
     "pname": "DynamicData",
-    "version": "7.9.5",
-    "hash": "sha256-3XjOMuFathku9oWyss360+Ze5UMP7tSmUbMoax7qONU="
+    "version": "8.4.1",
+    "hash": "sha256-r+haH5VlmZFJTEJ3UedsYybw+oddn/CSvfm6x7PrrQ4="
+  },
+  {
+    "pname": "GdkSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-NYjADgZG9TUQDIZiSSXDAxj5PyX/B7oKRo9f8Oyb4vI="
   },
   {
     "pname": "Gee.External.Capstone",
     "version": "2.3.0",
     "hash": "sha256-wdYT/F8SLL72OIVv/Q/hfLMfhlWMnhDNCTWx+wWlPoU="
   },
+  {
+    "pname": "GioSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-5THx4af5PghPnQxXdnsC+wtVcoslh+0636WkB1FaPYg="
+  },
+  {
+    "pname": "GLibSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-1pDRkKoUI9fLJBcTA2DBlpVccJl2GyAdL+VKjsFbttA="
+  },
   {
     "pname": "Glob",
     "version": "1.1.8",
     "hash": "sha256-GHnuCFIIkm2pEDYbDXSDF6gScCKPqmz9Fil1U7VNVIw="
   },
+  {
+    "pname": "GtkSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-sBvk5Ecf2i6c2fYVjMBVoXz0I6IlucOWeE2czZH9QHg="
+  },
   {
     "pname": "HarfBuzzSharp",
-    "version": "7.3.0",
-    "hash": "sha256-LlPQO/NYgIMWicvLOtWsQzCp512QpIImYDP9/n2rDOc="
+    "version": "8.3.1.1",
+    "hash": "sha256-614yv6bK9ynhdUnvW4wIkgpBe2sqTh28U9cDZzdhPc0="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "7.3.0",
-    "hash": "sha256-AEHjgqX0o+Fob0SeZ6EikGKoEe6rRxess5fVJ31UL0U="
+    "version": "8.3.1.1",
+    "hash": "sha256-sBbez6fc9axVcsBbIHbpQh/MM5NHlMJgSu6FyuZzVyU="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "7.3.0",
-    "hash": "sha256-6oFcdKb17UX5wyAUeCCKXGvzkf0w3MNdZOVMvs54tqw="
+    "version": "8.3.1.1",
+    "hash": "sha256-hK20KbX2OpewIO5qG5gWw5Ih6GoLcIDgFOqCJIjXR/Q="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "7.3.0",
-    "hash": "sha256-9VI0xCavuuIIStuQ7ipBfWu5HrAt+Kk/F2j57C1llTU="
+    "version": "8.3.1.1",
+    "hash": "sha256-mLKoLqI47ZHXqTMLwP1UCm7faDptUfQukNvdq6w/xxw="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "7.3.0",
-    "hash": "sha256-WnB7l73hneU9Kpbm8S9zEYbZHjFre24vWz0vl8+v28M="
+    "version": "8.3.1.1",
+    "hash": "sha256-Um4iwLdz9XtaDSAsthNZdev6dMiy7OBoHOrorMrMYyo="
   },
   {
     "pname": "Humanizer.Core",
@@ -114,6 +149,11 @@
     "version": "1.9.1",
     "hash": "sha256-bQdVn50eId1GzSQa9CFth0meKAQMYCFQ98zLN9pqL0k="
   },
+  {
+    "pname": "Libuv",
+    "version": "1.9.2",
+    "hash": "sha256-x8a7sO14ofLDvlVK78vrAG3MKpCQHBsOWyFU6IIPtJY="
+  },
   {
     "pname": "MicroCom.CodeGenerator",
     "version": "0.11.0",
@@ -136,48 +176,28 @@
   },
   {
     "pname": "Microsoft.AspNetCore.App.Ref",
-    "version": "6.0.31",
-    "hash": "sha256-rVxnpwa8B1weEzkJIxm+todHXrSdIT3KY38D09MncUI="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
-    "version": "6.0.31",
-    "hash": "sha256-z6HNgiyLyXN5+QlktIZmOQh9D4KRHWd6yonmKChEji4="
+    "version": "6.0.36",
+    "hash": "sha256-9jDkWbjw/nd8yqdzVTagCuqr6owJ/DUMi4BlUZT4hWU="
   },
   {
     "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
-    "version": "6.0.8",
-    "hash": "sha256-HYRPXOGEiwiNPjZj66Tkdhsua24RrL06ZlgNfYIROhE="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
-    "version": "6.0.31",
-    "hash": "sha256-Rq97wUeAD2bZhe0XRLB9Ffq1MBU/u4Yq45KwRLz7DRQ="
+    "version": "6.0.36",
+    "hash": "sha256-JQULJyF0ivLoUU1JaFfK/HHg+/qzpN7V2RR2Cc+WlQ4="
   },
   {
     "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
-    "version": "6.0.8",
-    "hash": "sha256-MI2coSanqLYP6OXZ3bRwsvldP7LNPxViBDX7UI3xrNI="
+    "version": "6.0.36",
+    "hash": "sha256-zUsVIpV481vMLAXaLEEUpEMA9/f1HGOnvaQnaWdzlyY="
   },
   {
     "pname": "Microsoft.AspNetCore.App.Runtime.osx-arm64",
-    "version": "6.0.31",
-    "hash": "sha256-QlAteE0egI+YzouNm4d8+yXRs9E0jfBTVl7KbMxSmnA="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.osx-arm64",
-    "version": "6.0.8",
-    "hash": "sha256-xSuoeeDmj7GX1HcJGL16LMR3CbYLHPNpaLsHzZbUBpM="
+    "version": "6.0.36",
+    "hash": "sha256-2seqZcz0JeUjkzh3QcGa9TcJ4LUafpFjTRk+Nm8T6T0="
   },
   {
     "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
-    "version": "6.0.31",
-    "hash": "sha256-c1hTOPeoH7STKevPryBv4+IL/7YMfTFm5EakMvrhfI4="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
-    "version": "6.0.8",
-    "hash": "sha256-t2F1+XniGrg0mI5ULmY1yswgeQB9x+69RQIANuBEJpE="
+    "version": "6.0.36",
+    "hash": "sha256-yxLafxiBKkvfkDggPk0P9YZIHBkDJOsFTO7/V9mEHuU="
   },
   {
     "pname": "Microsoft.AspNetCore.Authorization",
@@ -229,11 +249,21 @@
     "version": "1.1.1",
     "hash": "sha256-fAcX4sxE0veWM1CZBtXR/Unky+6sE33yrV7ohrWGKig="
   },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "5.0.0",
+    "hash": "sha256-bpJjcJSUSZH0GeOXoZI12xUQOf2SRtxG7sZV0dWS5TI="
+  },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "6.0.0",
     "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU="
   },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "8.0.0",
+    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+  },
   {
     "pname": "Microsoft.Build",
     "version": "16.9.0",
@@ -266,8 +296,13 @@
   },
   {
     "pname": "Microsoft.Build.Traversal",
-    "version": "3.2.0",
-    "hash": "sha256-ShJ7pIuI8GYb8X4XQjqtFUgmj1ABLj27MEieYtKO5RA="
+    "version": "4.1.0",
+    "hash": "sha256-N7N8s8Jb488mvuvN9+fl5leMJ1FZyPNKAS54/YC272Y="
+  },
+  {
+    "pname": "Microsoft.Build.Utilities.Core",
+    "version": "15.1.548",
+    "hash": "sha256-2pq/bkTm3Yba9+46GM/rSBQYN4w5NhtLUx+zBumhTxY="
   },
   {
     "pname": "Microsoft.Build.Utilities.Core",
@@ -344,21 +379,11 @@
     "version": "4.4.0",
     "hash": "sha256-p+fUPxpaEhHrZ4oBnYv2ffibZqW2hEQ75MajH4qpWnI="
   },
-  {
-    "pname": "Microsoft.CodeAnalysis.CSharp.Scripting",
-    "version": "3.8.0",
-    "hash": "sha256-fA9Qu+vTyMZ9REzxJ4aMg/SHCDRk4q9k4ZGUdynoHnA="
-  },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
     "version": "3.8.0",
     "hash": "sha256-i6PTXkHepgTXseFFg57iRh5thKtKYc9CH11y/qzDy8k="
   },
-  {
-    "pname": "Microsoft.CodeAnalysis.Scripting.Common",
-    "version": "3.8.0",
-    "hash": "sha256-866jMHp8kbc1FYpKuUWnd7ViU6kGJTAxPcL/IjXrT0I="
-  },
   {
     "pname": "Microsoft.CodeAnalysis.VisualBasic",
     "version": "1.3.0",
@@ -369,10 +394,15 @@
     "version": "3.8.0",
     "hash": "sha256-3D7xV3V1WsUU9OMMEOj+z9GouCDKXSBC4Z/Szs/OcWE="
   },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
+    "version": "3.9.0",
+    "hash": "sha256-Zzi/rXQA8BDJbUn9kKR7GB8dB7iwA1qlPnEkh8NMecU="
+  },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "1.0.3",
-    "hash": "sha256-vO0DJv2QNYfus4VzqVkNcnWQqmuUrM5le7supZRl/Uk="
+    "version": "17.12.0",
+    "hash": "sha256-lGjifppD0OBMBp28pjUfPipaeXg739n8cPhtHWoo5RE="
   },
   {
     "pname": "Microsoft.CodeCoverage",
@@ -410,20 +440,20 @@
     "hash": "sha256-BHuiTEkA76/9QIR9MG8SBhdExgKFFGd//2RjX8V3XJM="
   },
   {
-    "pname": "Microsoft.DotNet.ApiCompat.Tool",
-    "version": "7.0.305",
-    "hash": "sha256-/NVk9c4xO4p53Um+7Y96Nvg3cJAGqu5zPStn8jEMboI="
+    "pname": "Microsoft.DiaSymReader.Native",
+    "version": "1.4.1",
+    "hash": "sha256-WqYNnzChggBpnHiUtioEAOKCIUroPotNhXKhdEHCW1o="
   },
   {
-    "pname": "Microsoft.DotNet.GenAPI.Tool",
-    "version": "8.0.101-servicing.23580.12",
-    "hash": "sha256-h6u2nIE2pTlYjqk2/lBHXQafxqUVSbFStIiOFbs1sOM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/microsoft.dotnet.genapi.tool/8.0.101-servicing.23580.12/microsoft.dotnet.genapi.tool.8.0.101-servicing.23580.12.nupkg"
+    "pname": "Microsoft.DotNet.ApiCompat.Tool",
+    "version": "8.0.200",
+    "hash": "sha256-Qutyw575lW9rdv4DijFJiajlqhXzihLu+EqDHg84Ras="
   },
   {
-    "pname": "Microsoft.DotNet.PlatformAbstractions",
-    "version": "1.0.3",
-    "hash": "sha256-tE+2/zJAOpwaINSnmsq070K5xHQAzzqcrVkCxBFiXtk="
+    "pname": "Microsoft.DotNet.GenAPI.Tool",
+    "version": "8.0.300-preview.24115.44",
+    "hash": "sha256-kIXJd9Kws804fwux5/MgDI/WP1IyOgHn3SFBBLk9/Q4=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/a65e5cb4-26c0-410f-9457-06db3c5254be/nuget/v3/flat2/microsoft.dotnet.genapi.tool/8.0.300-preview.24115.44/microsoft.dotnet.genapi.tool.8.0.300-preview.24115.44.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.PlatformAbstractions",
@@ -460,11 +490,6 @@
     "version": "7.0.0",
     "hash": "sha256-55lsa2QdX1CJn1TpW1vTnkvbGXKCeE9P0O6AkW49LaA="
   },
-  {
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "1.0.3",
-    "hash": "sha256-NEcjABwtUqoDs6mrYKHJZ8Rn0EN5krHitnxghez6lO0="
-  },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
     "version": "6.0.0",
@@ -477,8 +502,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "2.1.0",
-    "hash": "sha256-0i4YUnMQ4DE0KDp47pssJLUIw8YAsHf2NZN0xoOLb78="
+    "version": "1.1.2",
+    "hash": "sha256-gcsWWS8p8b7YLJS6HQD4xOUAqjRWz9Hh7UUhd8cnK0k="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -520,10 +545,20 @@
     "version": "7.0.2",
     "hash": "sha256-yZTt2Fas0t1X4ISIW+nRkxKfkblEzGhAzhkwZ5cmj9o="
   },
+  {
+    "pname": "Microsoft.NET.ILLink.Analyzers",
+    "version": "7.0.100-1.23401.1",
+    "hash": "sha256-jGyhmj7DZxTv9Hir6YonkpL+SDsRore8Ph4RNN+2q94="
+  },
+  {
+    "pname": "Microsoft.NET.ILLink.Tasks",
+    "version": "7.0.100-1.23401.1",
+    "hash": "sha256-n95rHugj0BOtCBvv5209zJ5ttPX0A2+RWLjEwwtxgRA="
+  },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "15.7.0",
-    "hash": "sha256-nLJtEpXWWiRHlqFWWEQWyn/gajknHb8ByWN+ahf4GCo="
+    "version": "17.12.0",
+    "hash": "sha256-DKFEbhh2wPzahNeHdEoFig8tZh/LEVrFc5+zpT43Btg="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
@@ -537,104 +572,64 @@
   },
   {
     "pname": "Microsoft.NETCore.App",
-    "version": "2.0.0",
-    "hash": "sha256-op2W8RQ55eC+5TKYD1ZvuT0h6zSRqdxq7h5qlbWeHUk="
+    "version": "1.1.13",
+    "hash": "sha256-61vtB9akWVdnKJPYkDaTMW1/BIl2UAnMQgf1gChJ8Sc="
   },
   {
     "pname": "Microsoft.NETCore.App.Host.linux-arm64",
-    "version": "6.0.31",
-    "hash": "sha256-mjS1IKBwxDFT2UmcyC5ZMIQ3mWSADw887CIV0pZhQRc="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.linux-arm64",
-    "version": "6.0.8",
-    "hash": "sha256-myvahTEkTjNRKnuo9ZzTzwjP7KA7hLQWMwr0MHS/rq0="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.linux-x64",
-    "version": "6.0.31",
-    "hash": "sha256-VifKEirDStL5vpjnEe0hGsODssK20XBX/Mm6j8G4QIM="
+    "version": "6.0.36",
+    "hash": "sha256-9lC/LYnthYhjkWWz2kkFCvlA5LJOv11jdt59SDnpdy0="
   },
   {
     "pname": "Microsoft.NETCore.App.Host.linux-x64",
-    "version": "6.0.8",
-    "hash": "sha256-zWxsJKKcjbhFIn6Jw9b+uNjBO7iJqskB9XJVRs3MHyg="
+    "version": "6.0.36",
+    "hash": "sha256-VFRDzx7LJuvI5yzKdGmw/31NYVbwHWPKQvueQt5xc10="
   },
   {
     "pname": "Microsoft.NETCore.App.Host.osx-arm64",
-    "version": "6.0.31",
-    "hash": "sha256-unElfKN3Ro852wsIzgTIXJJPoYpvVjrsSIwxKtwLUGk="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.osx-arm64",
-    "version": "6.0.8",
-    "hash": "sha256-mrRRDarC+yNfriKeuRjp8gSuACpF4X9LBi/DkFXVgRI="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.osx-x64",
-    "version": "6.0.31",
-    "hash": "sha256-JiIXW9FPqjEb5cZHZ0otmmbY4gpgRdTZCxxuy12AJkw="
+    "version": "6.0.36",
+    "hash": "sha256-DaSWwYACJGolEBuMhzDVCj/rQTdDt061xCVi+gyQnuo="
   },
   {
     "pname": "Microsoft.NETCore.App.Host.osx-x64",
-    "version": "6.0.8",
-    "hash": "sha256-7AWIE6YEJ5p+IJ3VpE9lz/A8hV7OuO7Y40vIzntsOEg="
+    "version": "6.0.36",
+    "hash": "sha256-FrRny9EI6HKCKQbu6mcLj5w4ooSRrODD4Vj2ZMGnMd4="
   },
   {
     "pname": "Microsoft.NETCore.App.Ref",
-    "version": "6.0.31",
-    "hash": "sha256-p/KpNGwJfvoWNRn057o4t8u8La2LvsmOjF0i2W1URKU="
+    "version": "6.0.36",
+    "hash": "sha256-9LZgVoIFF8qNyUu8kdJrYGLutMF/cL2K82HN2ywwlx8="
   },
   {
     "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
-    "version": "6.0.31",
-    "hash": "sha256-N3xRbF5nQo9Okixqg1mN86L7VB72bpDR0C6wlfzntPI="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
-    "version": "6.0.8",
-    "hash": "sha256-m8XnqqAtXeJ+euVyaoeohhJYEO8RJDmqh161WEAxDBA="
+    "version": "6.0.36",
+    "hash": "sha256-k3rxvUhCEU0pVH8KgEMtkPiSOibn+nBh+0zT2xIfId8="
   },
   {
     "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
-    "version": "6.0.31",
-    "hash": "sha256-TE1DmzoBKO9qKoATBWZPRKXBRoRzs6AafKuubeSwgl8="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
-    "version": "6.0.8",
-    "hash": "sha256-lcmKA/sFan/GVZ2jZxGwiIh1ia+tSXD7MxHiEIiIzAU="
+    "version": "6.0.36",
+    "hash": "sha256-U8wJ2snSDFqeAgDVLXjnniidC7Cr5aJ1/h/BMSlyu0c="
   },
   {
     "pname": "Microsoft.NETCore.App.Runtime.osx-arm64",
-    "version": "6.0.31",
-    "hash": "sha256-Gh+/HbETPJ2LNX9vRo+e8CmbL3YacBUXGHNVcIEQrIQ="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.osx-arm64",
-    "version": "6.0.8",
-    "hash": "sha256-GTF6ir2SEPnaRbpJVIPN+am6xZzXIcFtG30PkjWVUBk="
+    "version": "6.0.36",
+    "hash": "sha256-UfLcrL2Gj/OLz0s92Oo+OCJeDpZFAcQLPLiSNND8D5Y="
   },
   {
     "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
-    "version": "6.0.31",
-    "hash": "sha256-ZZYzARixjQ42taRJLiTq0ykG1Hm8F/4RkZXM9lowhbI="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
-    "version": "6.0.8",
-    "hash": "sha256-WQYWx+gwEi1rtaADPn1M1sZ20iU2ronjUSEuWpTE5i8="
-  },
-  {
-    "pname": "Microsoft.NETCore.DotNetAppHost",
-    "version": "2.0.0",
-    "hash": "sha256-jT+oiSZkd9S88BeH5ZY0uXdQHvTXNFBotn9RncNsPXo="
+    "version": "6.0.36",
+    "hash": "sha256-0xIJYFzxdMcnCj3wzkFRQZSnQcPHzPHMzePRIOA3oJs="
   },
   {
     "pname": "Microsoft.NETCore.DotNetHost",
     "version": "1.0.1",
     "hash": "sha256-yiyZ4KGVRDZRgAuoSl4ZNWnRR3ityniyRPvzS799JOM="
   },
+  {
+    "pname": "Microsoft.NETCore.DotNetHost",
+    "version": "1.1.13",
+    "hash": "sha256-ABSnJTYxMiaHDSPYnAPL/HtsKP8O/VJLtiOcY7t2m9g="
+  },
   {
     "pname": "Microsoft.NETCore.DotNetHostPolicy",
     "version": "1.0.5",
@@ -642,8 +637,8 @@
   },
   {
     "pname": "Microsoft.NETCore.DotNetHostPolicy",
-    "version": "2.0.0",
-    "hash": "sha256-TnmtKfWidje2CVnwMb9Y0WcYroR3aHRoJFGxzb7z6f8="
+    "version": "1.1.13",
+    "hash": "sha256-NdFNKSBGNSRkTyDSZ8A3Pz0BokUbGacEKCHj0C5XBRQ="
   },
   {
     "pname": "Microsoft.NETCore.DotNetHostResolver",
@@ -652,14 +647,19 @@
   },
   {
     "pname": "Microsoft.NETCore.DotNetHostResolver",
-    "version": "2.0.0",
-    "hash": "sha256-qw/aGePgrpt97N8iKreCL5hzc2Cnoge2yefjVnEvxHc="
+    "version": "1.1.13",
+    "hash": "sha256-h7VP/TWHyELqOkrY0Rz/2WVz1Tolxw0a97di7AEZj80="
   },
   {
     "pname": "Microsoft.NETCore.Jit",
     "version": "1.0.7",
     "hash": "sha256-cVI+XBe6DGYecTKX+7zEXLqsl1amtDZiYZ12HnI3PKk="
   },
+  {
+    "pname": "Microsoft.NETCore.Jit",
+    "version": "1.1.13",
+    "hash": "sha256-HvGv28HuFAmNFqsRFoOAbnpZfGbfl85GnC3nfVksUWA="
+  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.0.1",
@@ -680,6 +680,11 @@
     "version": "1.1.1",
     "hash": "sha256-8hLiUKvy/YirCWlFwzdejD2Db3DaXhHxT7GSZx/znJg="
   },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.2",
+    "hash": "sha256-ra+EjvI8XzAqVvi0zeI3t3rIjgxuchAmvPeoboo6+LE="
+  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "2.0.0",
@@ -705,6 +710,11 @@
     "version": "1.0.7",
     "hash": "sha256-2x/Wjubyulx14Pm8jH0ru/TahHO6U64IahWVushTod4="
   },
+  {
+    "pname": "Microsoft.NETCore.Runtime.CoreCLR",
+    "version": "1.1.13",
+    "hash": "sha256-ipo9a8368HthedBRPxPsaQRAzLYZcdV0knVh4Bs9KtE="
+  },
   {
     "pname": "Microsoft.NETCore.Targets",
     "version": "1.0.1",
@@ -725,6 +735,11 @@
     "version": "1.1.3",
     "hash": "sha256-WLsf1NuUfRWyr7C7Rl9jiua9jximnVvzy6nk2D2bVRc="
   },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.4",
+    "hash": "sha256-7jbq5q8nsbjmeTf4IPGHTx160h8pmmaVWm3Uvk0sQME="
+  },
   {
     "pname": "Microsoft.NETCore.Windows.ApiSets",
     "version": "1.0.1",
@@ -732,33 +747,28 @@
   },
   {
     "pname": "Microsoft.NETFramework.ReferenceAssemblies",
-    "version": "1.0.2",
-    "hash": "sha256-CkB8iyn+WeG9rwCB5HFC/E4Dqr9W1ZQOAhbu2pHNgkQ="
-  },
-  {
-    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net45",
-    "version": "1.0.2",
-    "hash": "sha256-tADSnydJn3S88vurGVkhEuIwTex++RGbNTSg0Pq1B3c="
+    "version": "1.0.3",
+    "hash": "sha256-FBoJP5DHZF0QHM0xLm9yd4HJZVQOuSpSKA+VQRpphEE="
   },
   {
     "pname": "Microsoft.NETFramework.ReferenceAssemblies.net461",
-    "version": "1.0.2",
-    "hash": "sha256-4iJ/QJ2LhqTMrGsredRuQ/xSdYVnwwuwQP1ra8RtQ0s="
+    "version": "1.0.3",
+    "hash": "sha256-vVIonl+4dlCQuxibOZoGR3o1DAhjAYpFW15dnkUpjMk="
   },
   {
     "pname": "Microsoft.NETFramework.ReferenceAssemblies.net462",
-    "version": "1.0.2",
-    "hash": "sha256-3WtnbZTCk7hsajKYVqk86laxUPyytL6QfR9U6YVIGqw="
+    "version": "1.0.3",
+    "hash": "sha256-7mkqhFdDUAkQhV1MMwym6e+HwW4W90DkR00YcYXWbiE="
   },
   {
     "pname": "Microsoft.NETFramework.ReferenceAssemblies.net47",
-    "version": "1.0.2",
-    "hash": "sha256-ey9xZKPJysuA3p2IG+k+DN/0vLAl50SUbuRi3oG1AOI="
+    "version": "1.0.3",
+    "hash": "sha256-sefy6kV+6E/ayqZ9CzdEWzFgbk91yJOaV79KaDYAHUU="
   },
   {
     "pname": "Microsoft.NETFramework.ReferenceAssemblies.net472",
-    "version": "1.0.2",
-    "hash": "sha256-TLQ23nLAPXskvLZTuRs3vIj1AJKotpl/qs14PeUg3rY="
+    "version": "1.0.3",
+    "hash": "sha256-/6ClVwo5+RE5kWTQWB/93vmbXj37ql8iDlziKWm89Xw="
   },
   {
     "pname": "Microsoft.Reactive.Testing",
@@ -787,8 +797,13 @@
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "15.7.0",
-    "hash": "sha256-jOWsNS5O/0lENIPugExKoCkmUcelzRrtg1aZ6uU7FiA="
+    "version": "17.10.0",
+    "hash": "sha256-3YjVGK2zEObksBGYg8b/CqoJgLQ1jUv4GCWNjDhLRh4="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "17.12.0",
+    "hash": "sha256-3XBHBSuCxggAIlHXmKNQNlPqMqwFlM952Av6RrLw1/w="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
@@ -797,8 +812,8 @@
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "15.7.0",
-    "hash": "sha256-sNB7DvyDT8/JGTCxRV+QXLcIrNcEkRM+4wV7gkHDv8s="
+    "version": "17.12.0",
+    "hash": "sha256-rf8Sh0fQq44Sneuvs64unkkIHg8kOjDGWE35j9iLx5I="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
@@ -810,6 +825,11 @@
     "version": "10.0.1",
     "hash": "sha256-7HHzZcWLVTTQ1K1rCIyoB+UxLHMvOIz+O5av6XDa22A="
   },
+  {
+    "pname": "Microsoft.VisualBasic",
+    "version": "10.1.0",
+    "hash": "sha256-SvZNTJrYnD4vV9Hpd64U6izHu0zKpjDl4/uPp9xk6Ig="
+  },
   {
     "pname": "Microsoft.VisualStudio.SlnGen",
     "version": "8.5.17",
@@ -845,11 +865,46 @@
     "version": "4.7.0",
     "hash": "sha256-GHxnD1Plb32GJWVWSv0Y51Kgtlb+cdKgOYVBYZSgVF4="
   },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "5.0.0",
+    "hash": "sha256-mGUKg+bmB5sE/DCwsTwCsbe00MCwpgxsVW3nCtQiSmo="
+  },
   {
     "pname": "Microsoft.Win32.SystemEvents",
     "version": "6.0.0",
     "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
   },
+  {
+    "pname": "Microsoft.Windows.CsWin32",
+    "version": "0.3.106",
+    "hash": "sha256-S1uQa684taPb6uh69784ebVpXoirMoX+pxBRA+Rrzlg="
+  },
+  {
+    "pname": "Microsoft.Windows.SDK.Win32Docs",
+    "version": "0.1.42-alpha",
+    "hash": "sha256-6DvzmNzrGVfWmNJNqooj+Ya+7bAQlyeg7pmyKaUlIws="
+  },
+  {
+    "pname": "Microsoft.Windows.SDK.Win32Metadata",
+    "version": "60.0.34-preview",
+    "hash": "sha256-KdRe73sXipzMvm2BLmwwBZGh+l9isZDC9l8WFyUR1zM="
+  },
+  {
+    "pname": "Microsoft.Windows.WDK.Win32Metadata",
+    "version": "0.11.4-experimental",
+    "hash": "sha256-b3oKUKbr+3Udfl7RWzUY9BR/XWNsN+VmEkBxk6KiFo0="
+  },
+  {
+    "pname": "Microsoft.WindowsDesktop.App.Ref",
+    "version": "6.0.36",
+    "hash": "sha256-K8l2UQgrEOJt6w3Q4Jy7dJlXAI1gG6o+2NEBgmG8dG4="
+  },
+  {
+    "pname": "Microsoft.WindowsDesktop.App.Ref",
+    "version": "8.0.17",
+    "hash": "sha256-/qXchS21sqnrLcJ9BmJJTQuhFhAQMsnGowGbnTGhXZk="
+  },
   {
     "pname": "Mono.Cecil",
     "version": "0.11.5",
@@ -895,11 +950,6 @@
     "version": "13.0.1",
     "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
   },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "9.0.1",
-    "hash": "sha256-mYCBrgUhIJFzRuLLV9SIiIFHovzfR8Uuqfg6e08EnlU="
-  },
   {
     "pname": "Nito.AsyncEx.Context",
     "version": "5.1.2",
@@ -965,6 +1015,11 @@
     "version": "0.51.0",
     "hash": "sha256-CehsV2k6kiV8i618o0bxGYVqNr/I8A7Op0YAtffgteI="
   },
+  {
+    "pname": "PangoSharp",
+    "version": "3.24.24.95",
+    "hash": "sha256-YhltIz1jisJqR2ZxvbYy0ybi4oGw6qR2SkjF/2aWiBQ="
+  },
   {
     "pname": "Perfolizer",
     "version": "0.2.1",
@@ -972,19 +1027,24 @@
   },
   {
     "pname": "Quamotion.RemoteViewing",
-    "version": "1.1.21",
-    "hash": "sha256-vYqMRupugw7Q9fyDMxkeDqhfXh6KjOGzWA8aMc1z9gU="
+    "version": "1.1.179",
+    "hash": "sha256-UGTreuT5KMnBCCJaxm+xPf+s/xLcNHR3cEF1Ars369I="
   },
   {
-    "pname": "ReactiveUI",
-    "version": "18.3.1",
-    "hash": "sha256-1rf4icGRKTR3XIWJpkQJCG7ObRM+72ITB5K+ND1is9M="
+    "pname": "Quamotion.TurboJpegWrapper",
+    "version": "2.0.9",
+    "hash": "sha256-DLkL5i3q+y2AOg68oe6ROxgcwkPaLg7ViI3pytJd80k="
   },
   {
     "pname": "ReactiveUI",
     "version": "18.4.1",
     "hash": "sha256-IqaIu3xmShw3m/ko34SytnL9sIm/LQnTUZcda7CF7tA="
   },
+  {
+    "pname": "ReactiveUI",
+    "version": "20.1.1",
+    "hash": "sha256-p9l2GMzBRchKb4gW9pQ3DIKhs2O9fX3t/V7jDDztBqE="
+  },
   {
     "pname": "ReactiveUI.Validation",
     "version": "3.0.22",
@@ -1100,6 +1160,11 @@
     "version": "4.3.0",
     "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
   },
+  {
+    "pname": "runtime.any.System.Runtime",
+    "version": "4.3.1",
+    "hash": "sha256-LramSMkgf2+YTLIvvJQMMRwlK7SOyndKnp0uxGI5aBc="
+  },
   {
     "pname": "runtime.any.System.Runtime.Handles",
     "version": "4.0.1",
@@ -1160,6 +1225,11 @@
     "version": "4.3.0",
     "hash": "sha256-BgHxXCIbicVZtpgMimSXixhFC3V+p5ODqeljDjO8hCs="
   },
+  {
+    "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-x71fu6h7rUvjVmHCZ3KwGt6/z7KW9ymDso58QiN8ki4="
+  },
   {
     "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1170,6 +1240,26 @@
     "version": "4.3.2",
     "hash": "sha256-EbnOqPOrAgI9eNheXLR++VnY4pHzMsEKw1dFPJ/Fl2c="
   },
+  {
+    "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-Zu908yAE2vKu/eCWu/EtxeY0bpSu2jg+UPGGvQISq+k="
+  },
+  {
+    "pname": "runtime.debian.9-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-GUcJL2K0kCsYezHjbMAsdHuOEesXAnu2O5HejwJHSUM="
+  },
+  {
+    "pname": "runtime.debian.9-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-PcaO9QXsBKBGh5njpMvsPb56OshLsbqlb3M7QJY29Y4="
+  },
+  {
+    "pname": "runtime.fedora.23-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-bBGvl/naDY4JyFW9cWf3CY24xRZOW7a+yCFUqC1+jPs="
+  },
   {
     "pname": "runtime.fedora.23-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1180,6 +1270,16 @@
     "version": "4.3.2",
     "hash": "sha256-mVg02TNvJc1BuHU03q3fH3M6cMgkKaQPBxraSHl/Btg="
   },
+  {
+    "pname": "runtime.fedora.23-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-cmNlzevXubNf8vT43Xpa2utU1UQYKUM3fbayxhpnBek="
+  },
+  {
+    "pname": "runtime.fedora.24-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-Hb7qG4jufQ/csOMSTckxqEehoEykxMGWoWll/ltZHcQ="
+  },
   {
     "pname": "runtime.fedora.24-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1191,24 +1291,29 @@
     "hash": "sha256-g9Uiikrl+M40hYe0JMlGHe/lrR0+nN05YF64wzLmBBA="
   },
   {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.App",
-    "version": "2.0.0",
-    "hash": "sha256-twzpaOxUuJkREqhwC0PocLkpXyDcoPPTDaC90ckE4Yk="
+    "pname": "runtime.fedora.24-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-heEPCJqlnwfK+TLqdi0IB7CcOqPHQ+6jqKJLSfU0Gsc="
   },
   {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost",
-    "version": "2.0.0",
-    "hash": "sha256-hXs5zBlHfNy9pW7WyKhHo9UN7HRFMtd+d3cMg/GAzYc="
+    "pname": "runtime.fedora.27-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-fjXJWZWVFgFsjS2QxP81UNBYpgMBJmnRnf3i+TqkDOc="
   },
   {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy",
-    "version": "2.0.0",
-    "hash": "sha256-GWQcmZBgWcHMziYLdgxL7CS6SRPdeeSirPW51+w8rN8="
+    "pname": "runtime.fedora.27-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-jJhuPNmDpiWYQmaHJvwRdIt9h+uLSQc2q6q0dzhw8K4="
   },
   {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver",
-    "version": "2.0.0",
-    "hash": "sha256-yOukfbFamSrrzwaRo4Yti1M0q8DcVisDUK3Guue6B+E="
+    "pname": "runtime.fedora.28-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-VYGCOYcRD7sBA5U4red9RCZtfEZLm4pwN+jMEnuV4dY="
+  },
+  {
+    "pname": "runtime.fedora.28-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-Nr8c3+2urG0ePt7fFrkg/iWoICypipXeRz+Zws/ayaM="
   },
   {
     "pname": "runtime.native.System",
@@ -1220,6 +1325,11 @@
     "version": "4.3.0",
     "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
   },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.1",
+    "hash": "sha256-Ezxni8//ko4X51Urfz/crb0+dqWfq46eZvVyt0S0tso="
+  },
   {
     "pname": "runtime.native.System.IO.Compression",
     "version": "4.1.0",
@@ -1230,6 +1340,11 @@
     "version": "4.3.0",
     "hash": "sha256-DWnXs4vlKoU6WxxvCArTJupV6sX3iBbZh8SbqfHace8="
   },
+  {
+    "pname": "runtime.native.System.IO.Compression",
+    "version": "4.3.2",
+    "hash": "sha256-RAfk6Gxydtw9wr+XiHAm9nTIyYwvz7aAuxkWQIZKMN4="
+  },
   {
     "pname": "runtime.native.System.Net.Http",
     "version": "4.0.1",
@@ -1240,26 +1355,41 @@
     "version": "4.3.0",
     "hash": "sha256-c556PyheRwpYhweBjSfIwEyZHnAUB8jWioyKEcp/2dg="
   },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.3.1",
+    "hash": "sha256-S8mmFpkshoG1D6VgpqV6Ulmjr1lBY05IEvuk3rKFykY="
+  },
   {
     "pname": "runtime.native.System.Net.Security",
     "version": "4.0.1",
     "hash": "sha256-E64W+qCHZGYbhzQOEeToCob/4K8cTg3uOO7ltZG7ZNo="
   },
   {
-    "pname": "runtime.native.System.Security.Cryptography",
-    "version": "4.0.0",
-    "hash": "sha256-6Q8eYzC32BbGIiTHoQaE6B3cD81vYQcH5SCswYRSp0w="
+    "pname": "runtime.native.System.Net.Security",
+    "version": "4.3.1",
+    "hash": "sha256-wkigkBpSSOW5tuXHVpH5+nxiywwc1Mqpm76mUqNtFac="
   },
   {
     "pname": "runtime.native.System.Security.Cryptography",
     "version": "4.0.1",
     "hash": "sha256-L9UVeEUrdftpUHUhKFjDnAtqNmayCUW1y6o81UwbSVE="
   },
+  {
+    "pname": "runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-R1ckIsjIlUWi1CuW1nBXfGrQ5VcOgltpTOTZGvfmhlk="
+  },
   {
     "pname": "runtime.native.System.Security.Cryptography.Apple",
     "version": "4.3.0",
     "hash": "sha256-2IhBv0i6pTcOyr8FFIyfPEaaCHUmJZ8DYwLUwJ+5waw="
   },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.Apple",
+    "version": "4.3.1",
+    "hash": "sha256-Mt2QAjNH5nKnwpbyoUe2O+En97CP84EQFoS3CkmYXAM="
+  },
   {
     "pname": "runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1270,6 +1400,16 @@
     "version": "4.3.2",
     "hash": "sha256-xqF6LbbtpzNC9n1Ua16PnYgXHU0LvblEROTfK4vIxX8="
   },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-rp2iQsY5dl3jt9Qnw3NkexTqzKNBSxKPG6utsf4Kg0Q="
+  },
+  {
+    "pname": "runtime.opensuse.13.2-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-sr/eGXkdLgjNxgV/eV1oF4cfqVGf55WenpNa0ZSry9k="
+  },
   {
     "pname": "runtime.opensuse.13.2-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1280,6 +1420,16 @@
     "version": "4.3.2",
     "hash": "sha256-aJBu6Frcg6webvzVcKNoUP1b462OAqReF2giTSyBzCQ="
   },
+  {
+    "pname": "runtime.opensuse.13.2-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-UVFRdf1Am2bwb2Vgu5zY+px60ijYZ2wgKlPpxQpT8QM="
+  },
+  {
+    "pname": "runtime.opensuse.42.1-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-5KmN7sY808DpyvjOWjp6gAqmbtfCsjwhJshWI7tTj7M="
+  },
   {
     "pname": "runtime.opensuse.42.1-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1291,30 +1441,35 @@
     "hash": "sha256-Mpt7KN2Kq51QYOEVesEjhWcCGTqWckuPf8HlQ110qLY="
   },
   {
-    "pname": "runtime.osx-x64.Microsoft.NETCore.App",
-    "version": "2.0.0",
-    "hash": "sha256-ID6EkjtBZiVxcFXL6Q49uk1RtU1EuHr7bONRBy5APv8="
+    "pname": "runtime.opensuse.42.1-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-bTUoXnUQ0yUIO7PJoSSqPgqQe3VolkSrZeQtXb5OLjU="
   },
   {
-    "pname": "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost",
-    "version": "2.0.0",
-    "hash": "sha256-m1v9uLW9zTjQk1rkurj4b8pxbkspL444vqWaYzbj2tw="
+    "pname": "runtime.opensuse.42.3-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-VbeDgtYtQVf+KivvkAY+PmsC2O83k5Xw1GjyX+IuFaM="
   },
   {
-    "pname": "runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy",
-    "version": "2.0.0",
-    "hash": "sha256-juHe1IlyvVxBRgnOSpf7Kjzj8vgj1cW/TzXKaGx+EWg="
+    "pname": "runtime.opensuse.42.3-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-VGL9nvYCMOHAgl6K6nGX+ljhRBci0Aef7bAZLSA0u+Q="
   },
   {
-    "pname": "runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver",
-    "version": "2.0.0",
-    "hash": "sha256-Vs3E0CtQQnqZ+aV2opth17TydkfTb4+MsXB1H0Fr4s8="
+    "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-wCIUDRe/+SHqgi+MA/6WCltPzgj45ByOJ0pgRUgj5AE="
   },
   {
     "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.Apple",
     "version": "4.3.0",
     "hash": "sha256-serkd4A7F6eciPiPJtUyJyxzdAtupEcWIZQ9nptEzIM="
   },
+  {
+    "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.Apple",
+    "version": "4.3.1",
+    "hash": "sha256-J5RHzSIfUs001NsY82+ZXn0ZIqux+aLvY7uDuXjRd8U="
+  },
   {
     "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1325,6 +1480,16 @@
     "version": "4.3.2",
     "hash": "sha256-JvMltmfVC53mCZtKDHE69G3RT6Id28hnskntP9MMP9U="
   },
+  {
+    "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-740H2o1F3HP+A5hnhwt1CcmDBh+4CYi6ld2A/rFDbWM="
+  },
+  {
+    "pname": "runtime.rhel.7-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-sAhk4G0yyPhyQvGCCuwAprJekbOeuUwoDOOtnDjueZc="
+  },
   {
     "pname": "runtime.rhel.7-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1335,6 +1500,16 @@
     "version": "4.3.2",
     "hash": "sha256-QfFxWTVRNBhN4Dm1XRbCf+soNQpy81PsZed3x6op/bI="
   },
+  {
+    "pname": "runtime.rhel.7-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-Xk521T6ppCknW+sjLZUGHWINwbed90F6ObYRH4GQ58s="
+  },
+  {
+    "pname": "runtime.ubuntu.14.04-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-umaCInisoYFouiqT/1+IFamBRHvlBZM+I9KWzB7zLIA="
+  },
   {
     "pname": "runtime.ubuntu.14.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1345,6 +1520,16 @@
     "version": "4.3.2",
     "hash": "sha256-EaJHVc9aDZ6F7ltM2JwlIuiJvqM67CKRq682iVSo+pU="
   },
+  {
+    "pname": "runtime.ubuntu.14.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-HRGXRnddE8O3AaZIpJtk4WMkveU6VRl1eGlZ13AKewo="
+  },
+  {
+    "pname": "runtime.ubuntu.16.04-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-91Mzj5WfRtJ8Mt3j1OQeH/1drzcIjKOTuA1APSTwmA0="
+  },
   {
     "pname": "runtime.ubuntu.16.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1355,6 +1540,16 @@
     "version": "4.3.2",
     "hash": "sha256-PHR0+6rIjJswn89eoiWYY1DuU8u6xRJLrtjykAMuFmA="
   },
+  {
+    "pname": "runtime.ubuntu.16.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-ZXtvlK1Stke22Pnc8XdnpPl90ev078lnpiuXwtQXpzA="
+  },
+  {
+    "pname": "runtime.ubuntu.16.10-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-yzoyeD6IAVSbQpu0vEYa8fLNb3G2W0Pd/hsTJflyUNI="
+  },
   {
     "pname": "runtime.ubuntu.16.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.0",
@@ -1365,6 +1560,21 @@
     "version": "4.3.2",
     "hash": "sha256-LFkh7ua7R4rI5w2KGjcHlGXLecsncCy6kDXLuy4qD/Q="
   },
+  {
+    "pname": "runtime.ubuntu.16.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-SeyZLMv9GFxvt9blmfTAuWcMNc+dL0xhMCm2wUsHVK0="
+  },
+  {
+    "pname": "runtime.ubuntu.18.04-x64.runtime.native.System.Security.Cryptography",
+    "version": "4.3.4",
+    "hash": "sha256-mcqn4WFVrCAMTar0vu/c/1kfNFNZYf8S0jr661bq0lk="
+  },
+  {
+    "pname": "runtime.ubuntu.18.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.3",
+    "hash": "sha256-zhG1bm8Qj1I4XuYg047p3eFI36QrBqVGRTb+gQoCRG8="
+  },
   {
     "pname": "runtime.unix.Microsoft.Win32.Primitives",
     "version": "4.0.1",
@@ -1440,6 +1650,11 @@
     "version": "4.3.0",
     "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
   },
+  {
+    "pname": "runtime.unix.System.Private.Uri",
+    "version": "4.3.1",
+    "hash": "sha256-UsP1gf52scLlQ0qDZwruZN8D7c1dPU+mXYTtVSeXvrU="
+  },
   {
     "pname": "runtime.unix.System.Runtime.Extensions",
     "version": "4.1.0",
@@ -1450,6 +1665,11 @@
     "version": "4.3.0",
     "hash": "sha256-l8S9gt6dk3qYG6HYonHtdlYtBKyPb29uQ6NDjmrt3V4="
   },
+  {
+    "pname": "runtime.unix.System.Runtime.Extensions",
+    "version": "4.3.1",
+    "hash": "sha256-DmEGwc/C+ROQ2ZpN78D26w+y5TwTHywCZImmrB/sntg="
+  },
   {
     "pname": "Selenium.Support",
     "version": "3.141.0",
@@ -1495,6 +1715,11 @@
     "version": "5.0.0",
     "hash": "sha256-GKy9hwOdlu2W0Rw8LiPyEwus+sDtSOTl8a5l9uqz+SQ="
   },
+  {
+    "pname": "SharpCompress",
+    "version": "0.24.0",
+    "hash": "sha256-N30FJfFc2i7vC8A3q95LsjdparOCkmJIESXf+B7Cf40="
+  },
   {
     "pname": "SharpDX",
     "version": "4.0.1",
@@ -1552,48 +1777,43 @@
   },
   {
     "pname": "SixLabors.ImageSharp",
-    "version": "2.1.3",
-    "hash": "sha256-6f6WuuRdT7Lzbt80o9WC/B1R/DH5eYQR3yFtsU8GC4s="
+    "version": "2.1.9",
+    "hash": "sha256-5Gn8de23zgrlAzqH39kjVIHoGUrhNNxiVw1qNVJECvY="
   },
   {
     "pname": "SkiaSharp",
-    "version": "2.88.7",
-    "hash": "sha256-Ip3afwTr4QOqtwOUKqK6g/9Ug4dMSebTci5K29Jc3Dg="
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "2.88.7",
-    "hash": "sha256-QdQRN1IBjqohmI8U+6WJRPgOsh8a9soN2UvVObs1H1w="
+    "version": "2.88.9",
+    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "2.88.7",
-    "hash": "sha256-WgPldXSqPMm0TrdUWAyjge5rcRhd9G3/Ix/v/2NQvBc="
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
   },
   {
     "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "2.88.7",
-    "hash": "sha256-oIjFF+Rv+g8AKyNaaVAgnHX3eeP/l8K2sgHs9bRyUMw="
+    "version": "2.88.9",
+    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "2.88.7",
-    "hash": "sha256-+7RxCAr+ne9MZWdXKKpV4ZbHW0k6hLD20ZFWWOCiNYU="
-  },
-  {
-    "pname": "SourceLink",
-    "version": "1.1.0",
-    "hash": "sha256-/nt/6j6K//5S07aWxvt05Owa20oTBKuEZoHDgjxeRF4="
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
   },
   {
     "pname": "Splat",
-    "version": "14.4.1",
-    "hash": "sha256-i1yzIVpKdFjZMI4J8H970nZCxszklgDitYTEKKz0zA8="
+    "version": "14.5.1",
+    "hash": "sha256-qv/N4VN3MtCW3t/OJ77NGUMfPON2kHIq5BtrMTQLRUQ="
   },
   {
     "pname": "Splat",
-    "version": "14.5.1",
-    "hash": "sha256-qv/N4VN3MtCW3t/OJ77NGUMfPON2kHIq5BtrMTQLRUQ="
+    "version": "15.1.1",
+    "hash": "sha256-WipAVaUx2HrYNQ9LcYm496LndmSpVbuzJxzP9FA6Ohg="
   },
   {
     "pname": "System.AppContext",
@@ -1615,16 +1835,6 @@
     "version": "4.3.0",
     "hash": "sha256-XqZWb4Kd04960h4U9seivjKseGA/YEIpdplfHYHQ9jk="
   },
-  {
-    "pname": "System.Buffers",
-    "version": "4.4.0",
-    "hash": "sha256-KTxAhYawFG2V5VX1jw3pzx3IrQXRgn1TsvgjPgxAbqA="
-  },
-  {
-    "pname": "System.Buffers",
-    "version": "4.5.0",
-    "hash": "sha256-THw2znu+KibfJRfD7cE3nRYHsm7Fyn5pjOOZVonFjvs="
-  },
   {
     "pname": "System.Buffers",
     "version": "4.5.1",
@@ -1665,6 +1875,11 @@
     "version": "1.2.0",
     "hash": "sha256-FQ3l+ulbLSPhQ0JcQCC4D4SzjTnHsRqcOj56Ywy7pMo="
   },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "1.3.0",
+    "hash": "sha256-+AZvBzjAakdRHBOk4zRV6RTU7JV7p7K9XKMXpGIq1bs="
+  },
   {
     "pname": "System.Collections.Immutable",
     "version": "1.5.0",
@@ -1685,21 +1900,11 @@
     "version": "6.0.0",
     "hash": "sha256-DKEbpFqXCIEfqp9p3ezqadn5b/S1YTk32/EQK+tEScs="
   },
-  {
-    "pname": "System.Collections.NonGeneric",
-    "version": "4.0.1",
-    "hash": "sha256-jdCVXmGOsJ+2F0xAagCkiMZ91SGAm9iOhO2u4ksmKaU="
-  },
   {
     "pname": "System.Collections.NonGeneric",
     "version": "4.3.0",
     "hash": "sha256-8/yZmD4jjvq7m68SPkJZLBQ79jOTOyT5lyzX4SCYAx8="
   },
-  {
-    "pname": "System.Collections.Specialized",
-    "version": "4.0.1",
-    "hash": "sha256-qao6hk9XKdRtpsqdks2uOx5jqT41KpuTCb1cg4w/e/E="
-  },
   {
     "pname": "System.Collections.Specialized",
     "version": "4.3.0",
@@ -1722,29 +1927,24 @@
   },
   {
     "pname": "System.ComponentModel.Annotations",
-    "version": "4.5.0",
-    "hash": "sha256-15yE2NoT9vmL9oGCaxHClQR1jLW1j1ef5hHMg55xRso="
+    "version": "4.3.0",
+    "hash": "sha256-zQVRu6SnLS7aKetDaxvo7zAHWLOB7K/mtgs/uaQtYqk="
   },
   {
-    "pname": "System.ComponentModel.EventBasedAsync",
-    "version": "4.0.11",
-    "hash": "sha256-kAOQ9dEg+yDh5h56qSf36OTLJYRIcKftIcOqxfuJJR8="
+    "pname": "System.ComponentModel.Annotations",
+    "version": "4.5.0",
+    "hash": "sha256-15yE2NoT9vmL9oGCaxHClQR1jLW1j1ef5hHMg55xRso="
   },
   {
-    "pname": "System.ComponentModel.Primitives",
-    "version": "4.1.0",
-    "hash": "sha256-AIcFeZDeYbaI4V9lY8TtUG+xkUyhA8K8dYSDp5StZXE="
+    "pname": "System.ComponentModel.Annotations",
+    "version": "5.0.0",
+    "hash": "sha256-0pST1UHgpeE6xJrYf5R+U7AwIlH3rVC3SpguilI/MAg="
   },
   {
     "pname": "System.ComponentModel.Primitives",
     "version": "4.3.0",
     "hash": "sha256-IOMJleuIBppmP4ECB3uftbdcgL7CCd56+oAD/Sqrbus="
   },
-  {
-    "pname": "System.ComponentModel.TypeConverter",
-    "version": "4.1.0",
-    "hash": "sha256-HmzGTU2NVj8qUn1xCGxifOQ/e/HZCVvgIECzcJPaDJ0="
-  },
   {
     "pname": "System.ComponentModel.TypeConverter",
     "version": "4.3.0",
@@ -1790,6 +1990,11 @@
     "version": "4.3.0",
     "hash": "sha256-Xh3PPBZr0pDbDaK8AEHbdGz7ePK6Yi1ZyRWI1JM6mbo="
   },
+  {
+    "pname": "System.Console",
+    "version": "4.3.1",
+    "hash": "sha256-6vgjSBp0rBpp5qcpCWHNVSUJBzRign1h8cdk4Q75lNw="
+  },
   {
     "pname": "System.Diagnostics.Contracts",
     "version": "4.3.0",
@@ -1815,11 +2020,21 @@
     "version": "4.3.0",
     "hash": "sha256-OFJRb0ygep0Z3yDBLwAgM/Tkfs4JCDtsNhwDH9cd1Xw="
   },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "4.3.1",
+    "hash": "sha256-CEm2SE3rKFwKzk6W56RCSQNG0P/yyQRbPOfs7F1xZvg="
+  },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
     "version": "5.0.0",
     "hash": "sha256-6mW3N6FvcdNH/pB58pl+pFSCGWgyaP4hfVtC/SMWDV4="
   },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "8.0.1",
+    "hash": "sha256-zmwHjcJgKcbkkwepH038QhcnsWMJcHys+PEbFGC0Jgo="
+  },
   {
     "pname": "System.Diagnostics.EventLog",
     "version": "4.7.0",
@@ -1840,16 +2055,16 @@
     "version": "4.1.0",
     "hash": "sha256-OgW6ogQ+oYADYS0PHmwXdhrOKQJpqXlwzSvmfjTLNBg="
   },
+  {
+    "pname": "System.Diagnostics.Process",
+    "version": "4.3.0",
+    "hash": "sha256-Rzo24qXhuJDDgrGNHr2eQRHhwLmsYmWDqAg/P5fOlzw="
+  },
   {
     "pname": "System.Diagnostics.StackTrace",
     "version": "4.0.1",
     "hash": "sha256-gqqCAwpDsca242nli+fejgqwPAuwROv3NoNeOnFXSWA="
   },
-  {
-    "pname": "System.Diagnostics.TextWriterTraceListener",
-    "version": "4.0.0",
-    "hash": "sha256-GmInHGlq5ZTnT7qsxpKnXid11hcRXVBhA1N1zyePL/Y="
-  },
   {
     "pname": "System.Diagnostics.Tools",
     "version": "4.0.1",
@@ -1860,11 +2075,6 @@
     "version": "4.3.0",
     "hash": "sha256-gVOv1SK6Ape0FQhCVlNOd9cvQKBvMxRX9K0JPVi8w0Y="
   },
-  {
-    "pname": "System.Diagnostics.TraceSource",
-    "version": "4.0.0",
-    "hash": "sha256-cCjdPU7ow91HGf1hBIOLJMQGO6pNmF+N+5/Z38XJh9U="
-  },
   {
     "pname": "System.Diagnostics.TraceSource",
     "version": "4.3.0",
@@ -1890,6 +2100,11 @@
     "version": "4.7.0",
     "hash": "sha256-D3qG+xAe78lZHvlco9gHK2TEAM370k09c6+SQi873Hk="
   },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "5.0.2",
+    "hash": "sha256-+g0aHEpoLVNfmFY3/CaFiM6aMLiZQt0B4hDy8riPbyI="
+  },
   {
     "pname": "System.Drawing.Common",
     "version": "6.0.0",
@@ -1995,21 +2210,36 @@
     "version": "4.0.0",
     "hash": "sha256-OcLhbiHvn453sJsZBHe6RmtDlCaaarcqRB439HGU7mU="
   },
+  {
+    "pname": "System.IO.FileSystem.Watcher",
+    "version": "4.3.0",
+    "hash": "sha256-oZKNz25HIcDEFOuLXG5Ts9QJh6h/dPB0do0GlA2aD6g="
+  },
   {
     "pname": "System.IO.MemoryMappedFiles",
     "version": "4.0.0",
     "hash": "sha256-1VQa8FoMUNAsja31OvOn7ungif+IPusAe9YcR+kRF6o="
   },
+  {
+    "pname": "System.IO.MemoryMappedFiles",
+    "version": "4.3.0",
+    "hash": "sha256-ocgeII6Ir7bt99SpcEPEUsjQp/P6MaFV/PNXBBPyU7Q="
+  },
   {
     "pname": "System.IO.Pipelines",
-    "version": "6.0.0",
-    "hash": "sha256-xfjF4UqTMJpf8KsBWUyJlJkzPTOO/H5MW023yTYNQSA="
+    "version": "5.0.0",
+    "hash": "sha256-o5ATaT13t/Q+ejEO70N9qOzb2dLrjYxCba1plPJfu80="
   },
   {
     "pname": "System.IO.Pipelines",
     "version": "7.0.0",
     "hash": "sha256-W2181khfJUTxLqhuAVRhCa52xZ3+ePGOLIPwEN8WisY="
   },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "8.0.0",
+    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+  },
   {
     "pname": "System.IO.UnmanagedMemoryStream",
     "version": "4.0.1",
@@ -2050,21 +2280,26 @@
     "version": "4.0.1",
     "hash": "sha256-TV1F3KYFipPmPnWFjX6hOZQNFsG2m729EdgPSFzqY0Q="
   },
+  {
+    "pname": "System.Linq.Parallel",
+    "version": "4.3.0",
+    "hash": "sha256-Eg+h6/pxGTyol3LzlkV/DIWBIw16j0RYk4l37xhSDDQ="
+  },
   {
     "pname": "System.Linq.Queryable",
     "version": "4.0.1",
     "hash": "sha256-XOFRO+lyoxsWtIUJfg5JCqv9Gx35ASOc94WIR8ZMVoY="
   },
+  {
+    "pname": "System.Linq.Queryable",
+    "version": "4.3.0",
+    "hash": "sha256-EioRexhnpSoIa96Un0syFO9CP6l1jNaXYhp5LlnaLW4="
+  },
   {
     "pname": "System.Management",
     "version": "6.0.0",
     "hash": "sha256-uZEf0a+9a2dqmzJS1Qxm3TR5ZxBHfeBLNO+q6ct5QWU="
   },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.0",
-    "hash": "sha256-YOz1pCR4RpP1ywYoJsgXnVlzsWtC2uYKQJTg0NnFXtE="
-  },
   {
     "pname": "System.Memory",
     "version": "4.5.1",
@@ -2085,11 +2320,6 @@
     "version": "4.5.5",
     "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
   },
-  {
-    "pname": "System.Net.Http",
-    "version": "4.1.0",
-    "hash": "sha256-y6PnGuObJvOkhl9CXNFJQcV3SXuEz5yRLOCxGGTEucQ="
-  },
   {
     "pname": "System.Net.Http",
     "version": "4.1.2",
@@ -2130,11 +2360,21 @@
     "version": "4.0.11",
     "hash": "sha256-MLXxaUhHQC3pId/6r4q0EF37CIExt0+4Na8ZpUtRs44="
   },
+  {
+    "pname": "System.Net.Requests",
+    "version": "4.3.0",
+    "hash": "sha256-Ko2RmczmYgTRHvAvljbCYMGsDu/kEffA/RhMjHm1n10="
+  },
   {
     "pname": "System.Net.Security",
     "version": "4.0.1",
     "hash": "sha256-mCSeMKW/KJC+dJdkBOc+TW2RfpsMTsGHGnMsWXRVH+k="
   },
+  {
+    "pname": "System.Net.Security",
+    "version": "4.3.2",
+    "hash": "sha256-CAuJ0uLmDKRqbG42rBhHjHcKelYTE5gpjRlrvYNigas="
+  },
   {
     "pname": "System.Net.Sockets",
     "version": "4.1.0",
@@ -2150,11 +2390,21 @@
     "version": "4.0.1",
     "hash": "sha256-uJSV6kmL+V/9/ot1LhHXGCd8Ndcu6zk+AJ8wgGS/fYE="
   },
+  {
+    "pname": "System.Net.WebHeaderCollection",
+    "version": "4.3.0",
+    "hash": "sha256-wpRP3D/2YjpFmqU7Q42L/+/hChEVMlwU1sjysGVrQ1c="
+  },
   {
     "pname": "System.Numerics.Vectors",
     "version": "4.1.1",
     "hash": "sha256-Kv4FrStml5+X7hGDCLhJJaIwJDvdJdYMBfcCcOjNf/Y="
   },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.3.0",
+    "hash": "sha256-eog2Sp8CAntRlyp2Aar1tpAwDrojGFZ5LIdqsmuIchY="
+  },
   {
     "pname": "System.Numerics.Vectors",
     "version": "4.4.0",
@@ -2175,11 +2425,6 @@
     "version": "4.3.0",
     "hash": "sha256-gtmRkWP2Kwr3nHtDh0yYtce38z1wrGzb6fjm4v8wN6Q="
   },
-  {
-    "pname": "System.Private.DataContractSerialization",
-    "version": "4.1.1",
-    "hash": "sha256-OaE+ZcEfkpIkbdMOMAMiJa9vgiVP25FGuFrf+N/mafY="
-  },
   {
     "pname": "System.Private.DataContractSerialization",
     "version": "4.3.0",
@@ -2195,6 +2440,11 @@
     "version": "4.3.0",
     "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
   },
+  {
+    "pname": "System.Private.Uri",
+    "version": "4.3.1",
+    "hash": "sha256-ZLv7GSeGwc3IBCgRNG+Fe6mXHiamGs0LHXP6VVRWRVM="
+  },
   {
     "pname": "System.Private.Uri",
     "version": "4.3.2",
@@ -2205,6 +2455,16 @@
     "version": "5.0.0",
     "hash": "sha256-M5Z8pw8rVb8ilbnTdaOptzk5VFd5DlKa7zzCpuytTtE="
   },
+  {
+    "pname": "System.Reactive",
+    "version": "6.0.0",
+    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
+  },
+  {
+    "pname": "System.Reactive",
+    "version": "6.0.1",
+    "hash": "sha256-Lo5UMqp8DsbVSUxa2UpClR1GoYzqQQcSxkfyFqB/d4Q="
+  },
   {
     "pname": "System.Reflection",
     "version": "4.1.0",
@@ -2220,6 +2480,11 @@
     "version": "4.0.1",
     "hash": "sha256-GdjA81UywW1yeAyNi+MR5agmOXl859GrWwiOui2jT9U="
   },
+  {
+    "pname": "System.Reflection.DispatchProxy",
+    "version": "4.3.0",
+    "hash": "sha256-1VjBvaKBKRbOBs3lASinwL5KsDj9tjt+qxw4B3WmazY="
+  },
   {
     "pname": "System.Reflection.Emit",
     "version": "4.0.1",
@@ -2275,6 +2540,11 @@
     "version": "1.3.0",
     "hash": "sha256-a/RQr++mSsziWaOTknicfIQX/zJrwPFExfhK6PM0tfg="
   },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "1.4.1",
+    "hash": "sha256-u//H96H1iVxEQ4G5binHEU+UweE4VRtsnAr7dnxpNKQ="
+  },
   {
     "pname": "System.Reflection.Metadata",
     "version": "1.6.0",
@@ -2315,6 +2585,11 @@
     "version": "4.0.0",
     "hash": "sha256-NOax26EYc/L4bfedL2a33fg4sFXVkBwzVTQ41saJTsk="
   },
+  {
+    "pname": "System.Resources.Reader",
+    "version": "4.3.0",
+    "hash": "sha256-X5VL6eZkkKlBf0Dy/SGmE5XIx8YvgH+s5EuBZpKFAVI="
+  },
   {
     "pname": "System.Resources.ResourceManager",
     "version": "4.0.1",
@@ -2410,16 +2685,16 @@
     "version": "4.3.0",
     "hash": "sha256-MYpl6/ZyC6hjmzWRIe+iDoldOMW1mfbwXsduAnXIKGA="
   },
-  {
-    "pname": "System.Runtime.InteropServices.WindowsRuntime",
-    "version": "4.3.0",
-    "hash": "sha256-6b51jL+5CO5iMqXun95mPXsCvbko0uTL9VlU7EPy+i4="
-  },
   {
     "pname": "System.Runtime.Loader",
     "version": "4.0.0",
     "hash": "sha256-gE5/ehU3Qq5phhSxGuPmSv1DFVQeiyl1/+YyrO+I7lI="
   },
+  {
+    "pname": "System.Runtime.Loader",
+    "version": "4.3.0",
+    "hash": "sha256-syG1GTFjYbwX146BD/L7t55j+DZqpHDc6z28kdSNzx0="
+  },
   {
     "pname": "System.Runtime.Numerics",
     "version": "4.0.1",
@@ -2435,21 +2710,11 @@
     "version": "4.3.0",
     "hash": "sha256-Feic7MGKVG4imh7kpLkPHmApQzYjq7SxHnazh2wZkoQ="
   },
-  {
-    "pname": "System.Runtime.Serialization.Json",
-    "version": "4.0.2",
-    "hash": "sha256-thmzgYbyxoPYtkDdDwoG7wnVuVhFNwLUE2AsDfRf1yM="
-  },
   {
     "pname": "System.Runtime.Serialization.Json",
     "version": "4.3.0",
     "hash": "sha256-ivxJeBn0LjrKDZ2fFXwU1Z3Fd6GL0dqkvbpqcDJ86OI="
   },
-  {
-    "pname": "System.Runtime.Serialization.Primitives",
-    "version": "4.1.1",
-    "hash": "sha256-80B05oxJbPLGq2pGOSl6NlZvintX9A1CNpna2aN0WRA="
-  },
   {
     "pname": "System.Runtime.Serialization.Primitives",
     "version": "4.3.0",
@@ -2485,6 +2750,11 @@
     "version": "4.3.0",
     "hash": "sha256-tAJvNSlczYBJ3Ed24Ae27a55tq/n4D3fubNQdwcKWA8="
   },
+  {
+    "pname": "System.Security.Cryptography.Algorithms",
+    "version": "4.3.1",
+    "hash": "sha256-QlO/ppRk/OyDYHCimD867RAlKIOakidD0ICNOt63XNQ="
+  },
   {
     "pname": "System.Security.Cryptography.Cng",
     "version": "4.2.0",
@@ -2535,6 +2805,11 @@
     "version": "4.3.0",
     "hash": "sha256-DL+D2sc2JrQiB4oAcUggTFyD8w3aLEjJfod5JPe+Oz4="
   },
+  {
+    "pname": "System.Security.Cryptography.OpenSsl",
+    "version": "4.3.1",
+    "hash": "sha256-sMLZILSzx9IuoxNLNjzEc2wypCUci/0gHcpBYNMkf/Y="
+  },
   {
     "pname": "System.Security.Cryptography.Pkcs",
     "version": "4.7.0",
@@ -2570,6 +2845,11 @@
     "version": "4.3.0",
     "hash": "sha256-MG3V/owDh273GCUPsGGraNwaVpcydupl3EtPXj6TVG0="
   },
+  {
+    "pname": "System.Security.Cryptography.X509Certificates",
+    "version": "4.3.2",
+    "hash": "sha256-skaAtIqikbBv1586EocSiwg+QqBs9t5jKUAr/Qb9yi0="
+  },
   {
     "pname": "System.Security.Cryptography.Xml",
     "version": "4.7.0",
@@ -2665,6 +2945,11 @@
     "version": "6.0.0",
     "hash": "sha256-UemDHGFoQIG7ObQwRluhVf6AgtQikfHEoPLC6gbFyRo="
   },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "8.0.0",
+    "hash": "sha256-IUQkQkV9po1LC0QsqrilqwNzPvnc+4eVvq+hCvq8fvE="
+  },
   {
     "pname": "System.Text.Json",
     "version": "4.7.0",
@@ -2675,6 +2960,11 @@
     "version": "6.0.0",
     "hash": "sha256-9AE/5ds4DqEfb0l+27fCBTSeYCdRWhxh2Bhg8IKvIuo="
   },
+  {
+    "pname": "System.Text.Json",
+    "version": "8.0.3",
+    "hash": "sha256-ljBBGkResXv3MbrA14hR6QXo8SFLLV52GkpA+wxKdEo="
+  },
   {
     "pname": "System.Text.RegularExpressions",
     "version": "4.1.0",
@@ -2697,14 +2987,19 @@
   },
   {
     "pname": "System.Threading.Channels",
-    "version": "6.0.0",
-    "hash": "sha256-klGYnsyrjvXaGeqgfnMf/dTAMNtcHY+zM4Xh6v2JfuE="
+    "version": "8.0.0",
+    "hash": "sha256-c5TYoLNXDLroLIPnlfyMHk7nZ70QAckc/c7V199YChg="
   },
   {
     "pname": "System.Threading.Overlapped",
     "version": "4.0.1",
     "hash": "sha256-CAWZlavcuBQHs+kaSX9CmkpHF7wC8rFrug3XPb5KJzo="
   },
+  {
+    "pname": "System.Threading.Overlapped",
+    "version": "4.3.0",
+    "hash": "sha256-tUX099CChkqWiHyP/1e4jGYzZAjgIthMOdMmiOGMUNk="
+  },
   {
     "pname": "System.Threading.Tasks",
     "version": "4.0.11",
@@ -2720,6 +3015,11 @@
     "version": "4.6.0",
     "hash": "sha256-YYrT3GRzVBdendxt8FUDCnOBJi0nw/CJ9VrzcPJWLSg="
   },
+  {
+    "pname": "System.Threading.Tasks.Dataflow",
+    "version": "4.7.0",
+    "hash": "sha256-V3bvxQxZWRJ/yif6hNavATDNrNrMR02+u2+5vvENcBM="
+  },
   {
     "pname": "System.Threading.Tasks.Dataflow",
     "version": "4.9.0",
@@ -2755,6 +3055,11 @@
     "version": "4.0.1",
     "hash": "sha256-5VyRZ97Fug4reK/cQ6wsCrJ5jH53aGu1a4ZkKMZrnIQ="
   },
+  {
+    "pname": "System.Threading.Tasks.Parallel",
+    "version": "4.3.0",
+    "hash": "sha256-8H2vRmsn29MNfMmCeIL5vHfbM19jWaLDKNLzDonCI+c="
+  },
   {
     "pname": "System.Threading.Thread",
     "version": "4.0.0",
@@ -2785,11 +3090,6 @@
     "version": "4.3.0",
     "hash": "sha256-pmhslmhQhP32TWbBzoITLZ4BoORBqYk25OWbru04p9s="
   },
-  {
-    "pname": "System.ValueTuple",
-    "version": "4.5.0",
-    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
-  },
   {
     "pname": "System.Windows.Extensions",
     "version": "4.7.0",
@@ -2810,6 +3110,11 @@
     "version": "4.3.0",
     "hash": "sha256-QQ8KgU0lu4F5Unh+TbechO//zaAGZ4MfgvW72Cn1hzA="
   },
+  {
+    "pname": "System.Xml.ReaderWriter",
+    "version": "4.3.1",
+    "hash": "sha256-fjIJK5jpz99gON2TNpTq2jw3WVtoCFLO9rUvkE/byZU="
+  },
   {
     "pname": "System.Xml.XDocument",
     "version": "4.0.11",
@@ -2830,11 +3135,6 @@
     "version": "4.3.0",
     "hash": "sha256-kbuV4Y7rVJkfMp2Kgoi8Zvdatm9CZNmlKB3GZgANvy4="
   },
-  {
-    "pname": "System.Xml.XmlSerializer",
-    "version": "4.0.11",
-    "hash": "sha256-v6x4d6W18dijG5cDqQmVHdtWRf6Y4OkdBolT3d5g3wY="
-  },
   {
     "pname": "System.Xml.XmlSerializer",
     "version": "4.3.0",
@@ -2850,20 +3150,15 @@
     "version": "4.0.1",
     "hash": "sha256-H/zyMMB1YB8vd+StYJr99KLqWmSHhaP7RHDLRcFhzbo="
   },
-  {
-    "pname": "System.Xml.XPath.XmlDocument",
-    "version": "4.0.1",
-    "hash": "sha256-bK9AfAYrdSipdRbmo8Rk7394ku92UFNe2TEQF5+k/lA="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.15.0",
-    "hash": "sha256-4gk2vXDjKFaBh82gTkwg3c/5GRjiH+bvM5elfDSbKTU="
+    "version": "0.21.2",
+    "hash": "sha256-gaK/5aAummyin6ptnhaJbnA0ih4+2xADrtrLfFbHwYI="
   },
   {
     "pname": "Tmds.DBus.SourceGenerator",
-    "version": "0.0.13",
-    "hash": "sha256-ZZ2xGS7FK9FChLH4cnaradlOe7psN31rBy7t6nhzFHA="
+    "version": "0.0.21",
+    "hash": "sha256-YMu7ymEjhhXRBapXxyewxWK0EEqA1dKrNtdt0REne84="
   },
   {
     "pname": "Validation",
@@ -2872,8 +3167,8 @@
   },
   {
     "pname": "xunit",
-    "version": "2.4.2",
-    "hash": "sha256-tePXTtlRgTAhfnUzc13Y9MwowU/cKttl1qlzHLqhWS0="
+    "version": "2.9.2",
+    "hash": "sha256-h5+yTTfCmokCPy4lqdEw8RGzQlrlsQAW3Am0Jh0q7oo="
   },
   {
     "pname": "xunit.abstractions",
@@ -2887,13 +3182,13 @@
   },
   {
     "pname": "xunit.analyzers",
-    "version": "1.0.0",
-    "hash": "sha256-hZEaTaJN0bWw9q8tha5RziGlZ/lkDrj2S+QLQxgRjlw="
+    "version": "1.16.0",
+    "hash": "sha256-P5Bvl9hvHvF8KY1YWLg4tKiYxlfRnmHyL14jfSACDaU="
   },
   {
     "pname": "xunit.assert",
-    "version": "2.4.2",
-    "hash": "sha256-wMyRXZzDn9Se4c0Pzzn0U4YuKRiUtu6o4MoPjJPPzUU="
+    "version": "2.9.2",
+    "hash": "sha256-EE6r526Q4cHn0Ourf1ENpXZ37Lj/P2uNvonHgpdcnq4="
   },
   {
     "pname": "xunit.core",
@@ -2902,8 +3197,8 @@
   },
   {
     "pname": "xunit.core",
-    "version": "2.4.2",
-    "hash": "sha256-jRFoW8LSuqDINuJlno3xT3VfdkHFVEbDKctU/mISIMc="
+    "version": "2.9.2",
+    "hash": "sha256-zhjV1I5xh0RFckgTEK72tIkLxVl4CPmter2UB++oye8="
   },
   {
     "pname": "xunit.extensibility.core",
@@ -2912,8 +3207,8 @@
   },
   {
     "pname": "xunit.extensibility.core",
-    "version": "2.4.2",
-    "hash": "sha256-wlTMUOQg5NaAPEsWkNSr8QSPbbCNSicpFajp1rowCsA="
+    "version": "2.9.2",
+    "hash": "sha256-MQAC/4d67Nssu3R+pHPh6vHitBXQYxEEZkVVMGW720c="
   },
   {
     "pname": "xunit.extensibility.execution",
@@ -2922,8 +3217,8 @@
   },
   {
     "pname": "xunit.extensibility.execution",
-    "version": "2.4.2",
-    "hash": "sha256-l5Q60IBYWE5tYJCdFEEQnO5rIlXcNEM5S4Ut8vFnL2U="
+    "version": "2.9.2",
+    "hash": "sha256-f+9UfoPyK3JIDhQSW0Yu9c4PGqUqZC96DMINCYi2i80="
   },
   {
     "pname": "Xunit.Extensions.Ordering",
@@ -2935,16 +3230,26 @@
     "version": "2.4.2",
     "hash": "sha256-oIMjDcBeyaYeRVkO4m/t/dYjgXzfZLU3QOxGbD1LOEY="
   },
+  {
+    "pname": "xunit.runner.console",
+    "version": "2.9.2",
+    "hash": "sha256-GWwGJPeKkcr4naohxDcXX+Dt1aHuc9Sfl6wo3cMdScs="
+  },
   {
     "pname": "xunit.runner.visualstudio",
-    "version": "2.4.5",
-    "hash": "sha256-Gv7U1VPKfNb7IOWrwUGUKAeurKtE3AtQmegDFNkYHHk="
+    "version": "2.8.2",
+    "hash": "sha256-UlfK348r8kJuraywfdCtpJJxHkv04wPNzpUaz4UM/60="
   },
   {
     "pname": "Xunit.SkippableFact",
     "version": "1.4.13",
     "hash": "sha256-pLtx0/2oTKYO1Y1Vg3k/Eli2OWHT5uorGdBp2uXvFfw="
   },
+  {
+    "pname": "Xunit.StaFact",
+    "version": "1.2.46-alpha",
+    "hash": "sha256-GkHy4fEg8nvT2K+N/8KDPpJAtwLgVCLERZa5kO08e2E="
+  },
   {
     "pname": "YamlDotNet",
     "version": "11.2.1",
diff --git a/pkgs/by-name/av/avalonia/npm-deps.nix b/pkgs/by-name/av/avalonia/npm-deps.nix
index 0fe6baaaf664..c7380c7fc911 100644
--- a/pkgs/by-name/av/avalonia/npm-deps.nix
+++ b/pkgs/by-name/av/avalonia/npm-deps.nix
@@ -9,6 +9,6 @@
   }
   {
     path = "src/Browser/Avalonia.Browser/webapp";
-    hash = "sha256-LTQzT4ycLyGQs9T0sa2k/0wfG1GWCdeH9Wx2KeecOyU=";
+    hash = "sha256-aHF2enlIpeBi3a7rN0nBI24eztxC4nZC+g+4sRc12b4=";
   }
 ]
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 59cd85fc612a..fa93d59ca2b9 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -26,8 +26,7 @@ let
   dotnet-sdk =
     with dotnetCorePackages;
     combinePackages [
-      sdk_7_0_1xx-bin
-      runtime_6_0-bin
+      sdk_8_0_4xx
     ];
 
   npmDepsFile = ./npm-deps.nix;
@@ -47,14 +46,14 @@ stdenvNoCC.mkDerivation (
     }
     rec {
       pname = "Avalonia";
-      version = "11.0.11";
+      version = "11.3.2";
 
       src = fetchFromGitHub {
         owner = "AvaloniaUI";
         repo = "Avalonia";
         rev = version;
         fetchSubmodules = true;
-        hash = "sha256-Du8DEsZKl7rnVH9YZKAWTCpEQ/5HrNlgacgK/46kx/o=";
+        hash = "sha256-b7K8h2hqkLnXj3YIaRKUqlbWsDNhfWCEqH1W8K0lP6g=";
       };
 
       patches = [
@@ -117,6 +116,12 @@ stdenvNoCC.mkDerivation (
             --replace-fail \
               '<IsPackable>$(PackAvaloniaNative)</IsPackable>' \
               '<IsPackable>true</IsPackable>'
+
+          # stop 'Clean' target from removing node_modules
+          substituteInPlace nukebuild/Build.cs \
+            --replace-fail \
+              'Parameters.BuildDirs.ForEach(DeleteDirectory);' \
+              ""
         '';
 
       makeCacheWritable = true;
@@ -130,7 +135,7 @@ stdenvNoCC.mkDerivation (
       #  ---> System.ArgumentException: Could not find package 'Microsoft.DotNet.ApiCompat.Tool' using:
       #  - Project assets file '/build/source/nukebuild/obj/project.assets.json'
       #  - NuGet packages config '/build/source/nukebuild/_build.csproj'
-      makeEmptyNupkgInPackages = true;
+      linkNuGetPackagesAndSources = true;
 
       FONTCONFIG_FILE =
         let
@@ -144,6 +149,11 @@ stdenvNoCC.mkDerivation (
       preConfigure = ''
         # closed source (telemetry?) https://github.com/AvaloniaUI/Avalonia/discussions/16878
         dotnet remove packages/Avalonia/Avalonia.csproj package Avalonia.BuildServices
+
+        # upgrade to fix dependency downgrade
+        # https://github.com/AvaloniaUI/Avalonia/issues/9603
+        dotnet add tests/Avalonia.Direct2D1.UnitTests/Avalonia.Direct2D1.UnitTests.csproj \
+          package Microsoft.NETCore.App --version 1.1.13 --no-restore
       '';
 
       runtimeIds = [ (systemToDotnetRid stdenvNoCC.hostPlatform.system) ];
