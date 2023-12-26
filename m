From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Caido
Date: Tue, 26 Dec 2023 09:35:54 +0000
Message-ID: <267005.c1869407548@nixpkgs.nixlore.dev>
In-Reply-To: <267005@nixpkgs.nixlore.dev>
References: <267005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267005#issuecomment-1869407548
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after looking at this, the current method of distribution that is being used isn't one i'm super pumped about maintaining honestly.

1. obtaining of the latest version is indirect, and if we are to use github as a source the version number doesn't match the actual version of the package (which includes the git shorthash), so we have to go find that too:
    * e.g., the current version on github is 0.30.0, but we can't just take that url and apply it to a templated string to get the actual file url because they embed a git shorthash in the url: https://storage.googleapis.com/caido-releases/v0.30.0/caido-linux-v0.30.0-1e97aaa0.tar.gz
    * we don't have access to this shorthash because caido is closed-source, so there's no repo to pull the hash from.
    * the github release download is just a README file and the branding guidelines.
2. i couldn't find binary checksums from caido for package verification. we obviously generate our own, but i would like verification like i have [with portswigger](https://portswigger.net/burp/releases) for an application you're going to be allowing to be a root ca on your system.
3. ~~it seems effort has been put into abstracting the download url away from the user so it requires more manual effort than any other thing i maintain. i'm assuming there is a reason for this because it actually involves effort to do this nonstandard behaviour, but i'm not sure as to the reason presently.~~ i looked into this and it's effectively because of (1).

all of this applies twice (cli, gui) for each platform (x86_64, aarch64) and operating system (linux, darwin). shorthash suffixes do not match across platforms; i'm assuming (based on nothing but the phase of the moon) it's because they're from different branches.

i have pinged the caido discord as i'm actively interested in using caido and maintaining it if the situation improves, but i'm happy for someone else to package this if they are okay maintaining it with the current distribution mechanism.
