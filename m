From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 04 Dec 2025 11:26:44 +0000
Message-ID: <418136.r3539500593@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#pullrequestreview-3539500593
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Pro tip for reviewing this PR: whitespace-insensitive, and shows chunk moves by colouring the moved chunks: `git diff --color-moved -w 6e724ceb8871fc27d5874f86c63b7540ef665ffa~`

From this I gather the changes are:

* new option, `services.openssh.generateHostKeys`
* top level `config` is wrapped in `lib.mkMerge`, merging `sshd.service` and `sshd-keygen`
    * This makes sense, since `sshd-keygen` can now be enabled independently
* `sshd.service` `wants ` on `sshd-keygen` is conditional on `generateHostKeys`
    * This makes sense, since `services.openssh.enable && !services.openssh.generateHostKeys` is valid (and meaningful, e.g. with BYOK.
* `sshd-keygen.service` now has a wantedBy `multi-user.target`
    * This makes sense because if `!services.openssh.enable && services.openssh.generateHostKeys`  then some other target needs to pull in `sshd-keygen.service`
* Thorough tests.

LGTM, conditional on the comment I left re the release notes being in 26.05 instead.
