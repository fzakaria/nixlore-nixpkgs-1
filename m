From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Mon, 18 Nov 2024 13:46:48 +0000
Message-ID: <290513.rc1846617890@nixpkgs.nixlore.dev>
In-Reply-To: <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1846617890
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater {};
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tomhrr/cosh";
> +    description = "A concatenative command-line shell written in Rust";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ binarycat ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    homepage = "https://github.com/tomhrr/cosh";
    description = "Concatenative command-line shell written in Rust";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ binarycat ];
    platforms = lib.platforms.linux;
```
