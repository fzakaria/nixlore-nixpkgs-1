From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Sat, 23 Mar 2024 23:53:12 +0000
Message-ID: <298150.c2016634841@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2016634841
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With #298211 merged, there is no longer a need for using an overlay to apply the workaroud, you may just set
> 
> ```nix
> services.fprintd.package = pkgs.fprintd.overrideAttrs {
>   mesonCheckFlags = [
>     "--no-suite"
>     "fprintd:TestPamFprintd"
>   ];
> };
> ```

Unfortunately, this still fails with timeout errors
