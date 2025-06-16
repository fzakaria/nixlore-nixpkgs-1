From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Mon, 16 Jun 2025 08:49:49 +0000
Message-ID: <414360.c2975643468@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#issuecomment-2975643468
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, as of writing, [Linphone 6.0 does **not** yet sport chat messages](https://gitlab.linphone.org/BC/public/linphone-desktop/-/blob/e18a1f78e8843907ced1103d9b13e735be2600d6/CHANGELOG.md#600-2025-04-17) (it's being implemented as I write these lines). So if you're intent on getting it in nixpkgs right now, it'll have to be a different package to avoid regressions in functionality.

Linphone 6 being a rewrite with Qt 6, I'm not entirely sure how close the build system will be to 5.2. Personally, I work on the [Flexisip](https://gitlab.linphone.org/BC/public/flexisip#flexisip) project so I'm not too familiar with the desktop project, but I'll try to help as best I can.

I have, myself, attempted an upgrade, some time ago, to a version that would later become roughly 5.2.3. I did not upstream it here at the time as it was not stable yet. It built and ran for me on NixOS for some months. (a recent upgrade of NixOS broke it in ways I did not get time to investigate. IIRC OpenGL related.) You can still find the MR [here](https://gitlab.linphone.org/BC/public/linphone-desktop/-/merge_requests/670/diffs). Some of the changes might still be of use to you when you get around to compiling linphone-desktop, although I reckon most of it won't, since I was attempting to write a derivation in-source.

W.r.t. updating linphone libraries, have you read [this comment](https://github.com/NixOS/nixpkgs/blob/bbd1bde68c7347c6c0f680bafec8d58fbff9a018/pkgs/applications/networking/instant-messengers/linphone/default.nix#L20-L34)? Belledonne Communications tries to keep tagging mostly coherent, but the highest guarantee of interop is to stick to the versions (recursively) recorded in the commits of the desktop or [SDK](https://gitlab.linphone.org/BC/public/linphone-sdk) projects.

W.r.t. `msopenh264`, [in the diff you linked](https://gitlab.linphone.org/BC/public/msopenh264/-/commit/fd732b1e916a8ba507b63f5dca6e50880e199952#631c8d07f5ea23b9a9f6c57f5389dfcf94bc33b7_55_42), it seems the `ENABLE_SHARED` option has been replaced with a `BUILD_SHARED_LIBS` variable. Have you tried enabling that?
