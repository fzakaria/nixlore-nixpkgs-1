From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinfoil-cli: init at 0.0.11
Date: Sat, 05 Apr 2025 18:42:38 +0000
Message-ID: <391189.rc2029943783@nixpkgs.nixlore.dev>
In-Reply-To: <391189.rc2006049982@nixpkgs.nixlore.dev>
References: <391189@nixpkgs.nixlore.dev> <391189.rc2006049982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391189#discussion_r2029943783
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinfoil-cli/package.nix b/pkgs/by-name/ti/tinfoil-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "tinfoil-cli";
> +    rev = "v${version}";
> +    hash = "sha256-rd1aD6M593mRL2hCxZe7cS8PXiYBma2E6AG7oaLjfJs=";
> +  };
> +
> +  vendorHash = "sha256-PGtifBDWDws/EVwgvjlzV49Xlcb1eO0HQEMDu3srbYY=";
> +
> +  doCheck = false;

The checks runs https://github.com/tinfoilsh/tinfoil-cli/blob/main/attestation_verify_test.go which requires internet access 
```
Running phase: checkPhase                                                      
time="2025-04-05T18:39:16Z" level=info msg="Fetching latest release for tinfoilsh/default-models-nitro"
time="2025-04-05T18:39:16Z" level=fatal msg="Failed to fetch latest release: Get \"https://api.github.com/repos/tinfoilsh/default-models-nitro/releases/latest\
": dial tcp: lookup api.github.com on [::1]:53: read udp [::1]:38912->[::1]:53: read: connection refused"
FAIL    github.com/tinfoilsh/tinfoil-cli        0.005s                          
FAIL                              
```
They just verify that the binary is able to properly interact with tinfoil infrastructure using their public model registries. I figure we can safely disable them
