From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Tue, 27 Aug 2024 21:19:47 +0000
Message-ID: <334700.rc1733537967@nixpkgs.nixlore.dev>
In-Reply-To: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1733537967
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Take screnshots of your reMarkable tablet over SSH";
> +    homepage = "https://github.com/cloudsftp/reSnap";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ _404wolf ];
> +    mainProgram = name;

Changes to `meta` should not cause a rebuild, which would happen if `name` changes. We should explicitly set this.

```suggestion
    mainProgram = "reSnap";
```
