From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Thu, 23 Jan 2025 09:42:05 +0000
Message-ID: <376060.c2609334136@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2609334136
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why it was done the way it was done before?

The `doCheck` guard is added in #327264, saying it would be "useful when running the tests separately in `passthru.tests`."

I doubt guarding the flags this way would be as effective as intended, as neither `checkPhase` (`installCheckPhase`) nor `checkInputs` (`installCheckInputs`) are guarded.
