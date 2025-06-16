From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Mon, 16 Jun 2025 14:21:14 +0000
Message-ID: <414360.c2976856937@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#issuecomment-2976856937
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, as of writing, [Linphone 6.0 does not yet sport chat messages](https://gitlab.linphone.org/BC/public/linphone-desktop/-/blob/e18a1f78e8843907ced1103d9b13e735be2600d6/CHANGELOG.md#600-2025-04-17) (it's being implemented as I write these lines). So if you're intent on getting it in nixpkgs right now, it'll have to be a different package to avoid regressions in functionality.

I didn't notice that. Thanks for explaining. I will just use 5.x then. WIll it still receive updates?

Also, since mbedtls 2 won't receive any more updates (see [release notes 2.28.10](https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-2.28.10)), is openssl a proper alternative? Or should we just wait until the work on version 6 is finished?

> W.r.t. updating linphone libraries, have you read [this comment](https://github.com/NixOS/nixpkgs/blob/bbd1bde68c7347c6c0f680bafec8d58fbff9a018/pkgs/applications/networking/instant-messengers/linphone/default.nix#L20-L34)? Belledonne Communications tries to keep tagging mostly coherent, but the highest guarantee of interop is to stick to the versions (recursively) recorded in the commits of the desktop or [SDK](https://gitlab.linphone.org/BC/public/linphone-sdk) projects.

Yes, I saw it. I only use tags which reference that specific commit referenced by the Linphone 5.2.6 SDK. I find the version numbers just more human-readable than a random commit id string. So, for example for belcard, my procedure works like this:

* Open Linphone Desktop 5.2.6 tag
* Follow [referenced Linphone SDK commit](https://gitlab.linphone.org/BC/public/linphone-sdk/-/tree/865f9ecb1edeae93730c7d7a415812c4b1b7df51)
* Follow [referenced belcard commit](https://gitlab.linphone.org/BC/public/belcard/-/tree/135e55d092cae59e7c8c1dc93227a175cde4b44b)
* Opening [referenced belcard commit](https://gitlab.linphone.org/BC/public/belcard/-/commit/135e55d092cae59e7c8c1dc93227a175cde4b44b) will list all tags which point to the referenced commit. Some of the projects have more tags referencing a commit, others have less, but all of them have 5.3.72 in common. So I understand it as the common ground for Linphone 5.2.6.

However, let me know if you are fine with it or if you would like to keep using the commit IDs.

> W.r.t. msopenh264, [in the diff you linked](https://gitlab.linphone.org/BC/public/msopenh264/-/commit/fd732b1e916a8ba507b63f5dca6e50880e199952#631c8d07f5ea23b9a9f6c57f5389dfcf94bc33b7_55_42), it seems the ENABLE_SHARED option has been replaced with a BUILD_SHARED_LIBS variable. Have you tried enabling that?

Thank you! That worked. I didn't dig that deep :)

So, all dependencies were updated and are able to build. Unfortunately the patches to the Linphone package don't apply anymore and the build system throws a couple of errors when I remove them from the build. I need to look into that and see what's wrong, but I could use some help as I'm not a CMake expert.
