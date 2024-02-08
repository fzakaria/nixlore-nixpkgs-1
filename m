From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Thu, 08 Feb 2024 21:28:26 +0000
Message-ID: <287105.c1934961472@nixpkgs.nixlore.dev>
In-Reply-To: <287105@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#issuecomment-1934961472
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes to `nixos-generate-config` seem wrong to me. The `networking.*` options are fine, and have `useNetworkd`-based implementations. The way this PR is written, this networkd configuration will clash with e.g. NetworkManager and probably break. So it seems to me like we should rather just work on merging #264967.
