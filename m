From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-json: fix tools not being added to the lockfile
Date: Thu, 19 Dec 2024 15:49:29 +0000
Message-ID: <366574.c2554737901@nixpkgs.nixlore.dev>
In-Reply-To: <366574@nixpkgs.nixlore.dev>
References: <366574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366574#issuecomment-2554737901
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've identified a few weird cases, however I'm not sure if that's just because the file hasn't been updated in a while, the non-determinism of nuget restores or an actual error in `nuget-to-json`:

```diff
diff --git a/pkgs/by-name/az/azure-artifacts-credprovider/deps.json b/pkgs/by-name/az/azure-artifacts-credprovider/deps.json
index 33747a3b6eae..1aab3d4e952d 100644
--- a/pkgs/by-name/az/azure-artifacts-credprovider/deps.json
+++ b/pkgs/by-name/az/azure-artifacts-credprovider/deps.json
@@ -2,1021 +2,625 @@
   {
     "pname": "Castle.Core",
     "version": "5.1.1",
-    "sha256": "1caf4878nvjid3cw3rw18p9cn53brfs5x8dkvf82xvcdwc3i0nd1"
+    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/a319f538-6c19-4e2e-9df3-0222939da271/nuget/v3/flat2/castle.core/5.1.1/castle.core.5.1.1.nupkg"
   },
diff --git a/pkgs/by-name/be/beatsabermodmanager/deps.json b/pkgs/by-name/be/beatsabermodmanager/deps.json
index e5670991426c..9008a5c585d0 100644
--- a/pkgs/by-name/be/beatsabermodmanager/deps.json
+++ b/pkgs/by-name/be/beatsabermodmanager/deps.json
@@ -1,531 +1,267 @@
 [
   {
     "pname": "Avalonia",
-    "version": "11.0.999-cibuild0030643-beta",
-    "sha256": "0bcc3h5hxy8mfkgxn07vnnq2rn8whn2gx3d67lmlpm01r16rndyc",
-    "url": "https://pkgs.dev.azure.com/AvaloniaUI/aa84306f-2981-47b9-8206-edb3bed6250d/_packaging/5ebc1fbc-7d49-4641-8a57-d18c55ed6602/nuget/v3/flat2/avalonia/11.0.999-cibuild0030643-beta/avalonia.11.0.999-cibuild0030643-beta.nupkg"
+    "version": "11.2.3",
+    "hash": "sha256-NUoyXJkIsgbkcKFVb10VRafM4ViHs801c/7vhu3ssUY="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.0.2023020321",
-    "sha256": "1az4s1g22ipak9a3xfh55z2h3rm6lpqh7svbpw6ag4ysrgsjjsjd"
+    "version": "2.1.22045.20230930",
+    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.29",
+    "hash": "sha256-WPHRMNowRnYSCh88DWNBCltWsLPyOfzXGzBqLYE7tRY="
   },
diff --git a/pkgs/by-name/do/dotnet-outdated/deps.json b/pkgs/by-name/do/dotnet-outdated/deps.json
index 15ea0e4232a4..ed19b871e666 100644
--- a/pkgs/by-name/do/dotnet-outdated/deps.json
+++ b/pkgs/by-name/do/dotnet-outdated/deps.json
@@ -2,186 +2,111 @@
   {
     "pname": "CsvHelper",
     "version": "30.0.1",
-    "sha256": "0v01s672zcrd3fjwzh14dihbal3apzyg3dc80k05a90ljk8yh9wl"
+    "hash": "sha256-lCfo0ZQUJFXABIi18fy/alC1YGwkwM+lGy2zL47RAWw="
   },
   {
     "pname": "McMaster.Extensions.CommandLineUtils",
     "version": "4.0.2",
-    "sha256": "1x2a60vjq0n6mb7bfjlggbvp8vpq0m7ls5x4bwff2g2qxhw09rbv"
-  },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "7.0.0",
-    "sha256": "1waiggh3g1cclc81gmjrqbh128kwfjky3z79ma4bd2ms9pa3gvfm"
+    "hash": "sha256-e+UEOOxYPOEcX6QXTU8F+G5093qPSrfOqsYCLDcwSvQ="
   },
diff --git a/pkgs/by-name/fs/fsautocomplete/deps.json b/pkgs/by-name/fs/fsautocomplete/deps.json
index e61b4f49af58..6e8ad3f5f05c 100644
--- a/pkgs/by-name/fs/fsautocomplete/deps.json
+++ b/pkgs/by-name/fs/fsautocomplete/deps.json
@@ -99,46 +99,6 @@
     "version": "5.0.5",
     "hash": "sha256-Dy8f5tIU/uwv6Nyjq8iomIWTi/IArKEnCGY7XvRoGyo="
   },
-  {
-    "pname": "FSharp.Core",
-    "version": "4.3.4",
-    "hash": "sha256-styyo+6mJy+yxE0NZG/b1hxkAjPOnJfMgd9zWzCJ5uk="
-  },
-  {
-    "pname": "FSharp.Core",
-    "version": "4.7.0",
-    "hash": "sha256-7aa4bga9XWLkq7J5KXv8Bilf1KGum77lSUqp+ooYIUg="
-  },
-  {
-    "pname": "FSharp.Core",
-    "version": "4.7.2",
-    "hash": "sha256-1eDe16w8+syA35AtrSiViMHQYgwBqmdViS4yCa4AMZ8="
-  },
-  {
-    "pname": "FSharp.Core",
-    "version": "5.0.1",
-    "hash": "sha256-WPkytjnHlThxzYlPvmpICMfR+4ANTiWNGjEA6LoAcBA="
-  },
diff --git a/pkgs/by-name/ju/juniper/deps.json b/pkgs/by-name/ju/juniper/deps.json
index 104f47f7479f..c48931622df2 100644
--- a/pkgs/by-name/ju/juniper/deps.json
+++ b/pkgs/by-name/ju/juniper/deps.json
@@ -2,201 +2,191 @@
   {
     "pname": "FParsec",
     "version": "1.1.1",
-    "sha256": "01s3zrxl9kfx0264wy0m555pfx0s0z165n4fvpgx63jlqwbd8m04"
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
-    "version": "8.0.5",
-    "sha256": "1m9gp68z0wyv0xxr4aqc1c2v6v8grml3jxkiqabddn46d6gsisqh"
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
-    "version": "8.0.5",
-    "sha256": "15vadqfi0w7sdq0rh35rb9ph4h4qbal2i5m5ifabbfwjp7348z9c"
+    "hash": "sha256-BFTUFsdUDtPf3Y7YYsIHGnR3SykVeE6MAN3NRHv+Qwc="
   },
diff --git a/pkgs/by-name/lu/lumafly/deps.json b/pkgs/by-name/lu/lumafly/deps.json
index abad0032e38c..12b7e1aed425 100644
--- a/pkgs/by-name/lu/lumafly/deps.json
+++ b/pkgs/by-name/lu/lumafly/deps.json
@@ -1,727 +1,767 @@
 [
+  {
+    "pname": "Avalonia",
+    "version": "11.0.0",
+    "hash": "sha256-7QE0MtD1QDiG3gRx5xW33E33BXyEtASQSw+Wi3Lmy3E="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "11.0.0-rc1.1",
+    "hash": "sha256-tcIOUqi/EmV2mKfrhvIfYKSHt9fNbXeGzuqbvhY29pU="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "11.0.0-rc2.2",
+    "hash": "sha256-zZt7orObJHiqifXc7Kws/u8a63FDq9Lq14WUB2PvW8s="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "11.0.3",
+    "hash": "sha256-DM7gkkqMClJ7IoZW6nX1I1GULm4kIZq2e50+g0YZ5sU="
+  },
   {
     "pname": "Avalonia",
     "version": "11.0.4",
-    "sha256": "0jid0x90dc8m609wqwbq87014yzih2iimz74wm6zi1j02k080jk0"
+    "hash": "sha256-YEqAwBRAhvhN5eT8GqOA8XsSwEF4ccwTMBWxBlIHLUo="
   },
```

My internet is also super unstable and so some repositories might have timed out and others responded causing these changes.
