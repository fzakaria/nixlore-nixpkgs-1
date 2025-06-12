From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Thu, 12 Jun 2025 19:02:13 +0000
Message-ID: <405600.c2967869070@nixpkgs.nixlore.dev>
In-Reply-To: <405600@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#issuecomment-2967869070
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh-session
$ git branch --show-current
nix-prefetch-pijul

$ git rev-parse HEAD
a9aa6247376daf78047ed7be6ab95794e7e20b04

$ uname -srvm
Linux 6.12.32 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jun  4 12:43:54 UTC 2025 x86_64

$ nix-build -A nix-prefetch-scripts
/nix/store/0snfa185pn0vq18nbbpr3325s5vdhgi5-nix-prefetch-scripts

$ result/bin/nix-prefetch-pijul --help
Usage: nix-prefetch-pijul [options] [REMOTE] [STATE [EXPECTED-HASH]]

Options:
	--name <NAME>       Symbolic store path name to use for the result.
	--remote <REMOTE>   URL for the Pijul repository.
	--change <CHANGE>   Clone a specific change.
	--state <STATE>     Clone a specific state.
	--channel <CHANNEL> Channel name (default: ‘main’).
	--hash <HASH>       Expected hash.
	--help              Show this help message.

$ result/bin/nix-prefetch-pijul --change UQHPBWMKSWYFEWRXDDJ7RPSPTWJ2T2HVPVRBA3GWZPT7PF4DBJYQC https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering
Repository created at /tmp/pijul-clone-tmp-VY276Nt6/fetchpijul
Downloading changes  [==================================================] 1/1 [00:00:01]
Downloading changes  [==================================================] 2/2 [00:00:00]
Completing changes... done!
{
	"remote": "https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering",
	"channel": "main",
	"change": "UQHPBWMKSWYFEWRXDDJ7RPSPTWJ2T2HVPVRBA3GWZPT7PF4DBJYQC",
	"path": "/nix/store/bb4sw61908njg0p65npd8r67zb0fg5ds-fetchpijul",
	"sha256": "07zclwdkl0bz1bk91rd5nfqqyz42kkr4q60hx0zcx37p3dnn2r2v",
	"hash": "sha256-W2RhbRv3jM4+6BAYTPKcgnyPsbOl5ZDmCn8BOhun7B8="
}

$ result/bin/nix-prefetch-pijul --state DUWNJEAZCSSE6FIKUMGWKXZKDNIQABT5KUCPFQ573RRNL7453N4QC https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering
Repository created at /tmp/pijul-clone-tmp-RCKljyvx/fetchpijul
Downloading changes  [==================================================] 2/2 [00:00:00]
Applying changes     [==================================================] 2/2 [00:00:00]
Downloading changes  [==================================================] 2/2 [00:00:00]
Completing changes... done!                                                                                                                                {
	"remote": "https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering",
	"channel": "main",
	"state": "DUWNJEAZCSSE6FIKUMGWKXZKDNIQABT5KUCPFQ573RRNL7453N4QC",
	"path": "/nix/store/bb4sw61908njg0p65npd8r67zb0fg5ds-fetchpijul",
	"sha256": "07zclwdkl0bz1bk91rd5nfqqyz42kkr4q60hx0zcx37p3dnn2r2v",
	"hash": "sha256-W2RhbRv3jM4+6BAYTPKcgnyPsbOl5ZDmCn8BOhun7B8="
}

$ result/bin/nix-prefetch-pijul --change UQHPBWMKSWYFEWRXDDJ7RPSPTWJ2T2HVPVRBA3GWZPT7PF4DBJYQC --state DUWNJEAZCSSE6FIKUMGWKXZKDNIQABT5KUCPFQ573RRNL7453N4QC https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering
Error: Only one of ‘change’ or ‘state’ can be set

Usage: nix-prefetch-pijul [options] [REMOTE] [STATE [EXPECTED-HASH]]

Options:
	--name <NAME>       Symbolic store path name to use for the result.
	--remote <REMOTE>   URL for the Pijul repository.
	--change <CHANGE>   Clone a specific change.
	--state <STATE>     Clone a specific state.
	--channel <CHANNEL> Channel name (default: ‘main’).
	--hash <HASH>       Expected hash.
	--help              Show this help message.
	
$ result/bin/nix-prefetch-pijul --hash 07zclwdkl0bz1bk91rd5nfqqyz42kkr4q60hx0zcx37p3dnn2r2v https://nest.pijul.com
/toastal/test-lightweight-markup-language-rendering
{
	"remote": "https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering",
	"channel": "main",
	"path": "/nix/store/bb4sw61908njg0p65npd8r67zb0fg5ds-fetchpijul",
	"sha256": "07zclwdkl0bz1bk91rd5nfqqyz42kkr4q60hx0zcx37p3dnn2r2v",
	"hash": "sha256-W2RhbRv3jM4+6BAYTPKcgnyPsbOl5ZDmCn8BOhun7B8="
}

$ result/bin/nix-prefetch-pijul https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering
Repository created at /tmp/pijul-clone-tmp-ghE3B9Kd/fetchpijul
Downloading changes  [==================================================] 2/2 [00:00:00]
Applying changes     [==================================================] 2/2 [00:00:00]
Downloading changes  [==================================================] 2/2 [00:00:00]
Completing changes... done!
{
	"remote": "https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering",
	"channel": "main",
	"path": "/nix/store/bb4sw61908njg0p65npd8r67zb0fg5ds-fetchpijul",
	"sha256": "07zclwdkl0bz1bk91rd5nfqqyz42kkr4q60hx0zcx37p3dnn2r2v",
	"hash": "sha256-W2RhbRv3jM4+6BAYTPKcgnyPsbOl5ZDmCn8BOhun7B8="
}
	
$ ls /nix/store/bb4sw61908njg0p65npd8r67zb0fg5ds-fetchpijul
asciidoc  djot  LICENSE.txt  markdown  org-mode  README.txt  restructuredtext
```
