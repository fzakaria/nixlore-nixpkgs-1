From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Wed, 26 Nov 2025 17:32:32 +0000
Message-ID: <357208.c3582467241@nixpkgs.nixlore.dev>
In-Reply-To: <357208@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#issuecomment-3582467241
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `qiskit-nature`, `qiskit-finance`, and `qiskit-optimization` fails due to a missing dependency: `qiskit-algorithms` (not currently in nixpkgs). This likely went unnoticed during updates because these packages were already broken when qiskit itself was marked as broken.

I don't have time to package `qiskit-algorithms` and fix all the builds right now. Should I mark these packages as broken for now? This would essentially maintain the status quo, as they've been broken for the past few years anyway.

Regarding `qiskit-aer` failing to build on darwin: unfortunately, I don't have access to a darwin machine for testing, so I'm unable to diagnose the issue.
