From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Sun, 09 Mar 2025 16:52:02 +0000
Message-ID: <375774.c2708958336@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2708958336
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the implication of WITH_PROTOBUF being set?

It [enable or  disable protobuf support entirely](https://github.com/opencv/opencv/blob/12d182bf9e2fa518aafad75dd5b77835c75674b4/cmake/OpenCVFindProtobuf.cmake#L5). I had build or test problem without setting it. By reading the derivation, I thought that the original intention was to have the protobuf support by default so I switched this boolean to true.

From my understanding, what causes opencv to use a vendored protobuf is the [BUILD_PROTOBUF](https://github.com/opencv/opencv/blob/12d182bf9e2fa518aafad75dd5b77835c75674b4/cmake/OpenCVFindProtobuf.cmake#L27-L31) variable (set to false in our derivation). I do also think we shouldn't use vendored libs whenever possible indeed.
