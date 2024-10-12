From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Sat, 12 Oct 2024 12:53:15 +0000
Message-ID: <346281.rc1797697475@nixpkgs.nixlore.dev>
In-Reply-To: <346281.patch.54c14e4e858f@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.patch.54c14e4e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797697475
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Fast, scalable layer 2-4 multi-platform network stack running in userspace";
> +    homepage = "https://s3-docs.fd.io/vpp/${version}/";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ romner-set ];
> +    mainProgram = "vpp";
> +    platforms = platforms.linux;

One last thing: nested `with`s should not be used. The `with lib.maintainers` can stay, since the package will probably have more than one maintainer in the future.

```suggestion
  meta = {
    description = "Fast, scalable layer 2-4 multi-platform network stack running in user space";
    homepage = "https://s3-docs.fd.io/vpp/${version}/";
    license = [ lib.licenses.asl20 ];
    maintainers = with lib.maintainers; [ romner-set ];
    mainProgram = "vpp";
    platforms = lib.platforms.linux;
```
