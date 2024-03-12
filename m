From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Tue, 12 Mar 2024 10:27:14 +0000
Message-ID: <295234.c1991304359@nixpkgs.nixlore.dev>
In-Reply-To: <295234@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234#issuecomment-1991304359
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   RUSTC_BOOTSTRAP = true;
>   RUSTFLAGS = "--cfg tokio_unstable";
> ```
> 
> and `rev = "161840e3ff40e82701aa95fd168e929744e35cdd";` work for me.
> 
> Full file:
> 
> ```nix
> { fetchFromGitHub
> , rustPlatform
> , lib
> , ipset
> }:
> 
> rustPlatform.buildRustPackage rec{
>   pname = "trojan-rs";
>   version = "0.16.0-unstable-2024-02-18";
> 
>   src = fetchFromGitHub {
>     owner = "lazytiger";
>     repo = pname;
>     rev = "161840e3ff40e82701aa95fd168e929744e35cdd";
>     hash = "sha256-9c90WDP1TuNZwA3jOqwAqpSJzbFpPMtNUYUXSncJgKg=";
>   };
> 
>   cargoHash = "sha256-TDUi7MXp9fw8CoxhqQ9GBdIOOilsnn8tU2rW/QuT+jc=";
> 
>   buildInputs = [ ipset ];
> 
>   RUSTC_BOOTSTRAP = true;
>   RUSTFLAGS = "--cfg tokio_unstable";
> 
>   meta = with lib; {
>     homepage = "https://github.com/lazytiger/trojan-rs";
>     description = "Trojan server and proxy programs written in Rust";
>     license = licenses.mit;
>     mainProgram = "trojan";
>     maintainers = with maintainers; [ oluceps ];
>   };
> }
> ```

That works, thank you! Would you like to be the co-maintainer?
