From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Sat, 31 May 2025 10:21:40 +0000
Message-ID: <402019.c2924877580@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2924877580
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are additional points. IMHO I'd split the definition into multiple subpackages:
>
>    depthai-core-minimal (OpenCV without GTK support, optional CMake flags turned off)
>    depthai-core (OpenCV with GTK support, more CMake flags turned on)
>    depthai-core-full (turn on examples and tests, for C++ and Python)

Split the package into multiple based on enabled features.

> Also there are tests but they require HW attached or available on either the USB or network. Therefore they can't be just enabled and executed as part of the derivation, right? Or is there as it's similar to GPU as they are also not available in the sandbox environment but do have test suites.

Also the nix package builds as a part of `depthai-core` repo Github CI. The tests are next step to implement.

Lastly I'd like to also split further the outputs - probably `dev`, `out`, `python` and `share`.
