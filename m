From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:57:32 +0000
Message-ID: <276997.rc1438871962@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1438864209@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1438864209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438871962
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.maltego.com";
> +    description = "An open source intelligence and forensics application, enabling to easily gather information about DNS, domains, IP addresses, websites, persons, and so on";
> +    maintainers = with maintainers; [ emilytrau d3vil0p3r ];
> +    platforms = platforms.linux ++ platforms.darwin;

If I use the proposal code, I get this error:
```
error: Package ‘maltego-4.6.0’ in /home/athena/maltego/nixpkgs/pkgs/by-name/ma/maltego/package.nix:73 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           [
             "aarch64-linux"
             "armv5tel-linux"
             "armv6l-linux"
             "armv7a-linux"
             "armv7l-linux"
             "i686-linux"
             "loongarch64-linux"
             "m68k-linux"
             "microblaze-linux"
             "microblazeel-linux"
             "mips-linux"
             "mips64-linux"
             "mips64el-linux"
             "mipsel-linux"
             "powerpc64-linux"
             "powerpc64le-linux"
             "riscv32-linux"
             "riscv64-linux"
             "s390-linux"
             "s390x-linux"
             "x86_64-linux"
           ]
           [
             "x86_64-darwin"
             "i686-darwin"
             "aarch64-darwin"
             "armv7a-darwin"
           ]
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```
