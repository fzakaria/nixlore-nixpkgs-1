From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Tue, 19 Mar 2024 05:31:02 +0000
Message-ID: <286805.rc1529740131@nixpkgs.nixlore.dev>
In-Reply-To: <286805.rc1529563552@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev> <286805.rc1529563552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#discussion_r1529740131
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripzip-rs/package.nix b/pkgs/by-name/st/stripzip-rs/package.nix

I tried to do it with a shell script, but it was hacky and limited, because of lost compression information and weird anti-zipbomp-measures. (https://github.com/NixOS/nixpkgs/pull/278322)
By using a dedicated program I could make this wholr system more robust while making sure those issues were not present. However I made `stripzip-rs` before realizing that `strip-nondeterminism` was a thing. It does pretty much everything better.
