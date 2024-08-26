From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: unvendor esptool
Date: Mon, 26 Aug 2024 12:22:33 +0000
Message-ID: <337346.rc1731162865@nixpkgs.nixlore.dev>
In-Reply-To: <337346.patch.3b7343c7e741@nixpkgs.nixlore.dev>
References: <337346@nixpkgs.nixlore.dev> <337346.patch.3b7343c7e741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337346#discussion_r1731162865
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rns/unvendor-esptool.patch b/pkgs/development/python-modules/rns/unvendor-esptool.patch
> @@ -0,0 +1,280 @@
> [...]
> +                                 "--port", args.port,
> +                                 "--baud", args.baud_flash,
> +@@ -2344,7 +2330,7 @@ def main():
> +                     elif fw_filename == "rnode_firmware_tbeam_sx1262.zip":
> +                         if numeric_version >= 1.55:
> +                             return [
> +-                                sys.executable, flasher,
> ++                                "@esptool@"

```suggestion
+                                "@esptool@",
```
Same in other places (reminder for myself).
