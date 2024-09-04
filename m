From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: import virtualisation/qemu-vm.nix unconditionally
Date: Wed, 04 Sep 2024 14:13:31 +0000
Message-ID: <339511.c2329185059@nixpkgs.nixlore.dev>
In-Reply-To: <339511@nixpkgs.nixlore.dev>
References: <339511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339511#issuecomment-2329185059
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed with @YorikSar and he pointed out some downsides:
- There is a performance penalty to adding another universal import.
  - This is a general issue with the architecture of nixos that I think should be solved at a larger scale than avoiding a single import
- Maybe conceptually it makes more sense to Think about the conditional configuration as a separate namespace, rather than "if we are a vm". More like specialisations.
- Maybe this encourages people to use this feature to build generic VMs rather than testing out configurations, which is Not how this feature is designed, and it doesn't work well for it.
