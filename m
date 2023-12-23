From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Sat, 23 Dec 2023 15:08:16 +0000
Message-ID: <275597.rc1435627389@nixpkgs.nixlore.dev>
In-Reply-To: <275597.rc1435590347@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev> <275597.rc1435590347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#discussion_r1435627389
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -62,7 +62,7 @@ let finalPackage = buildDotnetModule rec {
>            send_error "timeout!\n"
>            exit 1
>          }
> -        expect ".NET Core SDK ${if sdk ? version then sdk.version else sdk_6_0.version}"
> +        expect ".NET Core SDK ${if sdk ? version then sdk.version else sdk_8_0.version}"

Oh, I'm sorry, I read your first message on my phone where the code block highlighting didn't show up.  I thought you were saying `sdk.version` and `sdk_8_0.version` were equivalent.  I see what you mean now.

Yeah, we should be able to do this:
```
diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index db7ad7d0b284..c25848bc5de1 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -53,7 +53,7 @@ let finalPackage = buildDotnetModule rec {
   executables = [ "OmniSharp" ];
 
   passthru.tests = let
-    with-sdk = sdk: runCommand "with-${if sdk ? version then sdk.version else "no"}-sdk"
+    with-sdk = sdk: runCommand "with-${sdk.version or "no"}-sdk"
       { nativeBuildInputs = [ finalPackage sdk expect ]; meta.timeout = 60; } ''
       HOME=$TMPDIR
       expect <<"EOF"
@@ -62,7 +62,7 @@ let finalPackage = buildDotnetModule rec {
           send_error "timeout!\n"
           exit 1
         }
-        expect ".NET Core SDK ${if sdk ? version then sdk.version else sdk_8_0.version}"
+        expect ".NET Core SDK ${sdk.version or sdk_8_0.version}"
         expect "{\"Event\":\"started\","
         send \x03
         expect eof
```
I just verified that the derivations are the same.
