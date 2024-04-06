From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 06 Apr 2024 15:59:03 +0000
Message-ID: <301949.c2041125006@nixpkgs.nixlore.dev>
In-Reply-To: <301949@nixpkgs.nixlore.dev>
References: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949#issuecomment-2041125006
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding tests, yes, we disabled them in CUDA builds because that limits the build to machines with nvidia cards. Good point about building the tests, that's unnecessary if they never get executed.

As far as gtest goes, it used to be in `nativeCheckInputs`, conditional for python. I moved it to `nativeBuildInputs` because of the disabled check phase. But from the log you posted, it seems to me the original location was correct, but I'd also expect it to not be required after disabling `-Donnxruntime_BUILD_UNIT_TESTS=ON`. I will investigate this.

AFAIK, `passhtru.tests` are indeed used for nixpkgs testing.

As I mentioned on Matrix, I also observed some n>cores cpu spikes, but they were very brief, we're talking a second or two so I didn't pay much attention to it. I think someone else from the maintainers could help shed light on what's going on with that, I only helped to add CUDA support.
