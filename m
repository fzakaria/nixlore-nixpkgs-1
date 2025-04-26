From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sat, 26 Apr 2025 06:49:34 +0000
Message-ID: <383191.c2831910626@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2831910626
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the whisperX source code, it doesn't look like it even uses onnxruntime tbh. That dep got added in this commit https://github.com/m-bain/whisperX/commit/272714e07da0e0d7145a63ddd3615f44a4080322 for some reason, but I'm pretty sure that was a mistake or something. the faster-whisper dep depends on it, so whisperX depends on it transitively of course (but faster-whisper doesn't have the strict =1.19 requirement), but there seems to be no reason to depend on it explicitly, let alone specifically on 1.19
