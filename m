From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Thu, 28 Dec 2023 01:52:14 +0000
Message-ID: <277213.c1870746827@nixpkgs.nixlore.dev>
In-Reply-To: <277213@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#issuecomment-1870746827
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're at it and since we'll trigger a rebuild anyway, there may be some refactorings to consider. Not meaning to hold the PR though.

For one, I'm still unsure if our `elfHasDynamicSection` does what it says it does. Maybe we could do something more explicit with `readelf`? The current implementation is:

```
elfHasDynamicSection() {
    patchelf --print-rpath "$1" >& /dev/null
}
```
