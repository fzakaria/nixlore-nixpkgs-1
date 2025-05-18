From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Sun, 18 May 2025 09:07:12 +0000
Message-ID: <402019.c2888873110@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2888873110
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are additional points. IMHO I'd split the definition into multiple subpackages:
- `depthai-core-minimal` (OpenCV without GTK support, optional CMake flags turned off)
- `depthai-core` (OpenCV with GTK support, more CMake flags turned on)
- `depthai-core-full` (turn on examples and tests, for C++ and Python)

Also there are tests but they require HW attached or available on either the USB or network. Therefore they can't be just enabled and executed as part of the derivation, right? Or is there as it's similar to GPU as they are also not available in the sandbox environment but do have test suites.

If so could set up hardware to run the tests to see if everything is working (I just use subset of the DAI features that in my case so far work).
