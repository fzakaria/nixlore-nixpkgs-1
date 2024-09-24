From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Tue, 24 Sep 2024 18:54:53 +0000
Message-ID: <339384.c2372065297@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372065297
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish I had seen this before! I created #344073 after several days of manually digging through each thing. Would you also be able to fix the startup app path issue as well in here?

@alexyao2015 Hi! I'm not exactly sure what you mean by "the startup app path issue"; I think my fix [here](https://github.com/Bvngee/nixpkgs/blob/6279e2360464fefc72a84e229d5db6336df14fb6/pkgs/by-name/bi/bitwarden-desktop/package.nix#L54-L55) accounts for what you're talking about but if I missed something I will definitely add it to this PR. 

Also, for anyone wanting to test this PR, note that you *don't* need biometrics hardware; all this feature does is integrate with polkit, which can be configured to authenticate in many different ways (by changing it's pam.d configuration to use eg. fprintd, yubikey, or just standard password prompts via polkit agents like polkit-gnome-authentication-agent-1). And yeah, as @jamesbirtles mentioned, you have to use NixOS's `environment.systemPackages` and not home manager's `home.packages` due to home manager [not installing polkit files properly](https://github.com/nix-community/home-manager/issues/5559).
