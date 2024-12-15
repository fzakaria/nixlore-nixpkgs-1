From: "useranon350" <useranon350@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ryujinx to use fork.
Date: Sun, 15 Dec 2024 15:31:43 +0000
Message-ID: <365389.patch.f1c3aa989f18@nixpkgs.nixlore.dev>
In-Reply-To: <365389@nixpkgs.nixlore.dev>
References: <365389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365389/commits/f1c3aa989f18e922a02f90099a74584942b28ffc
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryujinx/deps.nix    | 342 ++++++++++++++++++++++++----
 pkgs/by-name/ry/ryujinx/package.nix |  12 +-
 2 files changed, 303 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/ry/ryujinx/deps.nix b/pkgs/by-name/ry/ryujinx/deps.nix
index 3af2f7275daa..f980e6e26774 100644
--- a/pkgs/by-name/ry/ryujinx/deps.nix
+++ b/pkgs/by-name/ry/ryujinx/deps.nix
@@ -149,9 +149,9 @@
     hash = "sha256-680VgvYbZbztPQosO17r5y8vxg/Y/4Vmr5K3iLIJKMo=";
   })
   (fetchNuGet {
-    pname = "GtkSharp.Dependencies";
-    version = "1.1.1";
-    hash = "sha256-/IpSj5JnUTREfQsdA3XW+eqNhqApTds65DQoNpjl3jk=";
+    pname = "Gommon";
+    version = "2.6.5";
+    hash = "sha256-JpQs3FLEt3MThpmKmCkyCc/pXPwRPPGei92ONsOhzHo=";
   })
   (fetchNuGet {
     pname = "HarfBuzzSharp";
@@ -203,6 +203,261 @@
     version = "7.3.0";
     hash = "sha256-WnB7l73hneU9Kpbm8S9zEYbZHjFre24vWz0vl8+v28M=";
   })
+  (fetchNuGet {
+    pname = "Humanizer";
+    version = "2.14.1";
+    hash = "sha256-1wGwf5KAmDeiH0Dz8KcTdZw+UMkiNsjKOIOt/VJnnqE=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core";
+    version = "2.14.1";
+    hash = "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.af";
+    version = "2.14.1";
+    hash = "sha256-8CCgI7OweSa53cZWZBXQ8a7VVt/NPP16zHVBZvzU9KQ=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ar";
+    version = "2.14.1";
+    hash = "sha256-JRoP+brQgYBZI8OccH/jaM1Z482ZWBiqU2XL3KsIPw8=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.az";
+    version = "2.14.1";
+    hash = "sha256-ubwkbes9zrrisuXTcT4ZgOAiFsUieC6OLd4pgzxsE40=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.bg";
+    version = "2.14.1";
+    hash = "sha256-Xv6DP1xxxGVUfP44TZasWpxgQ/DkriljvmIMtHf+nGk=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.bn-BD";
+    version = "2.14.1";
+    hash = "sha256-6JpReIc3fkExvJIXzk6fUw56wJ78aTEg1dWQ6o+dQow=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.cs";
+    version = "2.14.1";
+    hash = "sha256-MGL86KxSbz0PkDo9+NRj6h1fDjPZXlxAtYNf0Zreg/4=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.da";
+    version = "2.14.1";
+    hash = "sha256-Gpw8kJbgz0KQS2mGY5tmrHqpgUO4abD7dSKIy//ONYM=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.de";
+    version = "2.14.1";
+    hash = "sha256-Eswv8aEQoxI9MZr2CvWtBUn5X9JRZTWQjRzHJkGj80g=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.el";
+    version = "2.14.1";
+    hash = "sha256-wCK2Uy/AV6FxPUSUM0NMbV14pAP+ss25AaVAHMQIeJA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.es";
+    version = "2.14.1";
+    hash = "sha256-iEHiQXKwg0ABDxh//HSrzwaVOlilQBFI96+GYzzTMwQ=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.fa";
+    version = "2.14.1";
+    hash = "sha256-2Js7k3nvwJvxAjq3yoLn7PUY2S8+vXfgESwU4SbvjaA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.fi-FI";
+    version = "2.14.1";
+    hash = "sha256-jOWo43r3dhiBsV9cCoDfqK/YqWj5LejZsnfkG6mlkpA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.fr";
+    version = "2.14.1";
+    hash = "sha256-WCbA+f4B3g/ml7KrkHkzpU2Fj38HtWc/ujoVY5F3lk4=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.fr-BE";
+    version = "2.14.1";
+    hash = "sha256-GydVmoEy+lwEQ1nM39QXSRhYNchqM47p7qhUEimN4Cw=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.he";
+    version = "2.14.1";
+    hash = "sha256-MMf3qjJ+yzxjMxOR7wMWf+eErxWLqpsdWKFhjNCOsyM=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.hr";
+    version = "2.14.1";
+    hash = "sha256-kBv2I9ns6L6D4XfXfyZS1VM6+YwF4yUkCmCA5zqvsok=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.hu";
+    version = "2.14.1";
+    hash = "sha256-vRje+kxqOsl1JCXAE0yDKvauUumzuEhNcnhNsdIdgVM=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.hy";
+    version = "2.14.1";
+    hash = "sha256-UL7PsK4msT5c96lk70/bVAxN63B71l8VOFtvuJQH9a0=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.id";
+    version = "2.14.1";
+    hash = "sha256-nIl64gCuZh4D527qI2hfQRvzt1mTJUCDGMIZwpS3C/A=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.is";
+    version = "2.14.1";
+    hash = "sha256-38vUQ1aVtlhK15kP9ZlDO0Nl0DcOA5iHx6F2SPN1gYM=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.it";
+    version = "2.14.1";
+    hash = "sha256-4ne0VRNi9OAj3bGCQgCy1BNYKMizoHykJ/lchmCsWdc=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ja";
+    version = "2.14.1";
+    hash = "sha256-oAilMM8J6LumV6qv3gSIBNTm7u2L4vV38cQXtME3PhM=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ko-KR";
+    version = "2.14.1";
+    hash = "sha256-b70HQl2IWVPATtaYGDyJ+Z6ioPtrM53vXzfTCHYgxpQ=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ku";
+    version = "2.14.1";
+    hash = "sha256-8LiEH7MaapMtkHFMj7Y3pG+g0QYuIa5gD3VR9nYQn+k=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.lv";
+    version = "2.14.1";
+    hash = "sha256-zyCsE5cD++u5shNIqCQUd+66FkUWOl+NfFrs2JduCaQ=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ms-MY";
+    version = "2.14.1";
+    hash = "sha256-pSdZLUi9oWo78nBh2DJunPhDR7THdZSZP0msCVbPsrY=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.mt";
+    version = "2.14.1";
+    hash = "sha256-mkX2reEvNpx9w6gtZw+6bkrnj3Di1qgVDMr9q0IeKCw=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.nb";
+    version = "2.14.1";
+    hash = "sha256-QvYJHqjO/SrelWYgtm8Sc7axs7J8wbJE+GbTgVw5LYs=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.nb-NO";
+    version = "2.14.1";
+    hash = "sha256-YW8y2XkmHjwqf2fztNB3rsn3+CgslF1TclITwp0fA9g=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.nl";
+    version = "2.14.1";
+    hash = "sha256-bQM7aXNQMBY+65NfMVQz/xYz9Ad2JC+ryXoB4lcYgmA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.pl";
+    version = "2.14.1";
+    hash = "sha256-IrPxHI4uQvBeMM9/8PaNueKwVkbN+1zFQlNWRjNfXEA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.pt";
+    version = "2.14.1";
+    hash = "sha256-XrlC15HNJFmDwLpHIUHb3Bec9A79msQCRB9Dvz8w4l0=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ro";
+    version = "2.14.1";
+    hash = "sha256-llXtfq4Tr5V2Q4dVD7J0IKITtpiWrFs50DAtJhcSuRI=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.ru";
+    version = "2.14.1";
+    hash = "sha256-lD0dB3mkbFfGExwVWZk6fv24MyQQ8Cdv5OrleuZeChg=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.sk";
+    version = "2.14.1";
+    hash = "sha256-EmyE+wssZwY6tAuEiFXGn5/yzVMZe7QEuTjOcByOXaA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.sl";
+    version = "2.14.1";
+    hash = "sha256-sWWxh7KZ8Y3Ps6GbBOHbU2GMsNZfkM+BOnUChf3fz4s=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.sr";
+    version = "2.14.1";
+    hash = "sha256-/bA3LULRFn5WYmCscr5R5vaFRjeHC0xjNiF7PXEJ8r0=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.sr-Latn";
+    version = "2.14.1";
+    hash = "sha256-43+o6oj0UNRJKiFoh57MGPSzlsWAq0eRtzlCrewDmVM=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.sv";
+    version = "2.14.1";
+    hash = "sha256-9lXrHveKDs1y/W3Qxd+MVcohhKEU7zNPx21GBVPp/rA=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.th-TH";
+    version = "2.14.1";
+    hash = "sha256-ldCsXINSvL2xom0SCtVQy+qX1IN5//EUoyIOwXiJ3k8=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.tr";
+    version = "2.14.1";
+    hash = "sha256-VZnO1vMXiR7egKEKJ6lBsj7eNgxhFzakFWsYYRW4u2U=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.uk";
+    version = "2.14.1";
+    hash = "sha256-rdvleUrKbj3c06A0O2MkgAZLtXLro9SPB1YqAGE1Vyg=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.uz-Cyrl-UZ";
+    version = "2.14.1";
+    hash = "sha256-Qso1Iz9MTLs63x4F00kK31TZAN4AoFaFsuVzM+1z38k=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.uz-Latn-UZ";
+    version = "2.14.1";
+    hash = "sha256-sVnkZTuEaHfMJIAZmSCqsspnKkYxK9eVBQZnAAqHNW4=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.vi";
+    version = "2.14.1";
+    hash = "sha256-5wDt72+HdNN3mt/iJkxV9LaH13Jc1qr1vB4Lz8ahIPs=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.zh-CN";
+    version = "2.14.1";
+    hash = "sha256-Z3qfFWyovcVT4Hqy51lgW2xGwyfI//Yfv90E0Liy1sw=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.zh-Hans";
+    version = "2.14.1";
+    hash = "sha256-BTGkMEkQYJKRp858EU7hwNOdsHRT+w6vAMa6H8JIyX4=";
+  })
+  (fetchNuGet {
+    pname = "Humanizer.Core.zh-Hant";
+    version = "2.14.1";
+    hash = "sha256-N3D1z5aoGwAZ6+ZxrWMtXgacvQcgDG+aLrQQI9uysmM=";
+  })
+  (fetchNuGet {
+    pname = "JetBrains.Annotations";
+    version = "2023.2.0";
+    hash = "sha256-Um10fSmO+21I7f+lbzzVq5e8GBijJ9amTvOlt362p1s=";
+  })
   (fetchNuGet {
     pname = "LibHac";
     version = "0.19.0";
@@ -218,6 +473,11 @@
     version = "0.11.0";
     hash = "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0=";
   })
+  (fetchNuGet {
+    pname = "Microsoft.Bcl.TimeProvider";
+    version = "8.0.1";
+    hash = "sha256-TQRaWjk1aZu+jn/rR8oOv8BJEG31i6mPkf3BkIR7C+c=";
+  })
   (fetchNuGet {
     pname = "Microsoft.CodeAnalysis.Analyzers";
     version = "3.0.0";
@@ -285,23 +545,23 @@
   })
   (fetchNuGet {
     pname = "Microsoft.IdentityModel.Abstractions";
-    version = "8.0.1";
-    hash = "sha256-zPWUKTCfGm4MWcYPU037NzezsFE1g8tEijjQkw5iooI=";
+    version = "8.1.2";
+    hash = "sha256-uS0TjGTpt6q38Xheiu93yK3u47qK/dveidZabyKu7m0=";
   })
   (fetchNuGet {
     pname = "Microsoft.IdentityModel.JsonWebTokens";
-    version = "8.0.1";
-    hash = "sha256-Xv9MUnjb66U3xeR9drOcSX5n2DjOCIJZPMNSKjWHo9Y=";
+    version = "8.1.2";
+    hash = "sha256-ASv9e7Q2Z5bfWfzCpQe5nQh782WISceFlxGwgJ51RHI=";
   })
   (fetchNuGet {
     pname = "Microsoft.IdentityModel.Logging";
-    version = "8.0.1";
-    hash = "sha256-FfwrH/2eLT521Kqw+RBIoVfzlTNyYMqlWP3z+T6Wy2Y=";
+    version = "8.1.2";
+    hash = "sha256-Yv1B2ETQTPm95LoNg2op4V5arrb0udDq/ZdfiZl/Sc0=";
   })
   (fetchNuGet {
     pname = "Microsoft.IdentityModel.Tokens";
-    version = "8.0.1";
-    hash = "sha256-beVbbVQy874HlXkTKarPTT5/r7XR1NGHA/50ywWp7YA=";
+    version = "8.1.2";
+    hash = "sha256-8fmgNOX1nyiNKrszZl3fvkxzCPuaeUbQJV45by8qRZs=";
   })
   (fetchNuGet {
     pname = "Microsoft.IO.RecyclableMemoryStream";
@@ -383,6 +643,11 @@
     version = "4.1.0";
     hash = "sha256-nDPiYdTFulqozEJrujr8/cqjG7m15Vkd/Frqem0Jr/w=";
   })
+  (fetchNuGet {
+    pname = "Open.NAT.Core";
+    version = "2.1.0.5";
+    hash = "sha256-LqG5L2APr11142fsZPQ3clk3tJfAYBMXi1rP0EM9zDg=";
+  })
   (fetchNuGet {
     pname = "OpenTK.Audio.OpenAL";
     version = "4.8.2";
@@ -413,6 +678,21 @@
     version = "4.8.2";
     hash = "sha256-a1MGtU+27pBNns55g8mOsxXpZxfEr6M62zLkIkkJTIY=";
   })
+  (fetchNuGet {
+    pname = "Projektanker.Icons.Avalonia";
+    version = "9.4.0";
+    hash = "sha256-SVzkayPUk/7WXQW2Wn3ri4ia92WvJoXTrPmcT8C+J8U=";
+  })
+  (fetchNuGet {
+    pname = "Projektanker.Icons.Avalonia.FontAwesome";
+    version = "9.4.0";
+    hash = "sha256-NscqtIdfn4vWrZbPeJuBq+w6ysAIOLXm3FI8TYUJv4M=";
+  })
+  (fetchNuGet {
+    pname = "Projektanker.Icons.Avalonia.MaterialDesign";
+    version = "9.4.0";
+    hash = "sha256-OTXZAbTsIWjJ7CduyuW57RoExC0eHYIwk9yq3TEGEXE=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Collections";
     version = "4.3.0";
@@ -548,36 +828,11 @@
     version = "4.3.0";
     hash = "sha256-l8S9gt6dk3qYG6HYonHtdlYtBKyPb29uQ6NDjmrt3V4=";
   })
-  (fetchNuGet {
-    pname = "Ryujinx.AtkSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-mK1zXkd6bdo7YqOm/rcI8MTniugvs5Kjw+esGmHYJxE=";
-  })
   (fetchNuGet {
     pname = "Ryujinx.Audio.OpenAL.Dependencies";
     version = "1.21.0.1";
     hash = "sha256-NHGzMcYduuYJjduIlf8M8zSQQuJcXAEaMNmKIqAgs3w=";
   })
-  (fetchNuGet {
-    pname = "Ryujinx.CairoSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-+gV4Vlkd0jMZ6yGCz1/KoiE32/O26gHOZiHXmZ292rE=";
-  })
-  (fetchNuGet {
-    pname = "Ryujinx.GdkSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-r1UK7YzhMOJ3Z8eWuUyTf0nGQ0Bdlic8Qri170ilEbs=";
-  })
-  (fetchNuGet {
-    pname = "Ryujinx.GioSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-sbfdn16UoQtcU9gAgvP2kjBUbYi9nKy09bmhvn9IGtU=";
-  })
-  (fetchNuGet {
-    pname = "Ryujinx.GLibSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-zZv0B4BvKuRdse8oqSbb4P6FFq79w4M+MCk8EqqLVWk=";
-  })
   (fetchNuGet {
     pname = "Ryujinx.Graphics.Nvdec.Dependencies";
     version = "5.0.3-build14";
@@ -588,16 +843,6 @@
     version = "1.2.0";
     hash = "sha256-vdDw6YGoyQzv6ustyXP6v7YWUIKEXaZOyUKAaVbRauI=";
   })
-  (fetchNuGet {
-    pname = "Ryujinx.GtkSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-2duc6+KLuctobfwqeuewxRLZnXn83QomF4rN0hEoMTc=";
-  })
-  (fetchNuGet {
-    pname = "Ryujinx.PangoSharp";
-    version = "3.24.24.59-ryujinx";
-    hash = "sha256-gGAK/aEfTUAxEihjlBOtHlhPZZFAwCasgUB/Umapva0=";
-  })
   (fetchNuGet {
     pname = "Ryujinx.SDL2-CS";
     version = "2.30.0-build32";
@@ -983,6 +1228,11 @@
     version = "8.0.0";
     hash = "sha256-XFcCHMW1u2/WujlWNHaIWkbW1wn8W4kI0QdrwPtWmow=";
   })
+  (fetchNuGet {
+    pname = "System.Text.Json";
+    version = "8.0.3";
+    hash = "sha256-ljBBGkResXv3MbrA14hR6QXo8SFLLV52GkpA+wxKdEo=";
+  })
   (fetchNuGet {
     pname = "System.Threading";
     version = "4.3.0";
diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
index 5b24e80d34bc..0998e9324de2 100644
--- a/pkgs/by-name/ry/ryujinx/package.nix
+++ b/pkgs/by-name/ry/ryujinx/package.nix
@@ -1,7 +1,7 @@
 { lib
 , buildDotnetModule
 , dotnetCorePackages
-, fetchzip
+, fetchFromGitHub
 , libX11
 , libgdiplus
 , ffmpeg
@@ -25,11 +25,13 @@
 
 buildDotnetModule rec {
   pname = "ryujinx";
-  version = "1.1.1401"; # Based off of the official github actions builds: https://github.com/Ryujinx/Ryujinx/actions/workflows/release.yml
+  version = "1.2.76"; # Based off of the official github actions builds: https://github.com/Ryujinx/Ryujinx/actions/workflows/release.yml
 
-  src = fetchzip {
-    url = "https://archive.org/download/ryujinx-5dbba-07e-33e-83c-9047dcbb-701c-9655edbbe-89086.tar/Ryujinx-5dbba07e33e83c9047dcbb701c9655edbbe89086.tar.gz";
-    hash = "sha256-UeJ3KE5e5H9crqroAxjmxYTf/Z4cbj41a6/1HW2nLcA=";
+  src = fetchFromGitHub {
+    owner = "GreemDev";
+    repo = "Ryujinx";
+    rev = "1.2.76";
+    hash = "sha256-RQbFN+XMEZtouUB7cvO3OdanUm6Is9V2L6q7dqzGQY4=";
   };
 
   enableParallelBuilding = false;
