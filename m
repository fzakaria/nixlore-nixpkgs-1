From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Fri, 13 Jun 2025 12:15:41 +0000
Message-ID: <414800.c2970209613@nixpkgs.nixlore.dev>
In-Reply-To: <414800@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2970209613
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This didn't work too well, yet:
>     * The run was cancelled - but still tried to push and posted comments: [NixOS/nixpkgs/actions/runs/15632399091](https://github.com/NixOS/nixpkgs/actions/runs/15632399091)

:cry: I guess the only solution is to look into rolling our own backport action, and/or contributing fixes/features to the existing upstream action?

Maybe we can try and go for something that skips jobs instead of cancelling them, as [discussed earlier](https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2954087993) :thinking: 

---

If nixpkgs did come up with a first-party action, would there be value in having it in a separate repo? Either a NixOS or nix-community org repo. Currently at least Stylix, Nixvim, and home-manager have implemented backport workflows based on the nixpkgs workflow, using the same upstream action. So maybe they'd want to make use of whatever implementation nixpkgs came up with? I guess one step at a time :grin:
