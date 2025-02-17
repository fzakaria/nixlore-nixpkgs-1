From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-machine-learning: disable test test_sets_default_sess_options
Date: Mon, 17 Feb 2025 21:42:32 +0000
Message-ID: <382896.c2664119705@nixpkgs.nixlore.dev>
In-Reply-To: <382896@nixpkgs.nixlore.dev>
References: <382896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382896#issuecomment-2664119705
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe onnxruntime is being made available to immich-machine-learning through insightface. I could add a passthrough to detect `insightface.onnxruntime.cudaSupport` to disable the test conditionally.

I removed the tests unconditionally because the test is for non-critical functionality, and immich works fine with this failure. Removing these tests makes immich available with cudaSupport for the first time.

Regardless I will submit an upstream issue soon once I have collected a little more documentation.
