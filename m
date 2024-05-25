From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 17:55:51 +0000
Message-ID: <314652.rc1614791369@nixpkgs.nixlore.dev>
In-Reply-To: <314652.r2079093920@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.r2079093920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614791369
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/srec/default.nix b/pkgs/development/embedded/srec/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bin2srec $out/bin
> +  '';
> +  meta = with lib; {
> +    description = "Binaries to convert Motorola SREC (S-Record) hex files";
> +    homepage = "https://github.com/arkku/srec";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ simoneruffini ];

```suggestion

  meta = {
    description = "Binaries to convert Motorola SREC (S-Record) hex files";
    homepage = "https://github.com/arkku/srec";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ simoneruffini ];
```
Using `with lib;` with `meta` is discouraged.

Please set the [`mainProgram`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram) and [`platforms`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-platforms)
