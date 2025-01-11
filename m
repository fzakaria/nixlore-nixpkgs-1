From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-messages: fix PIE hardening
Date: Sat, 11 Jan 2025 19:48:48 +0000
Message-ID: <372768.c2585388929@nixpkgs.nixlore.dev>
In-Reply-To: <372768@nixpkgs.nixlore.dev>
References: <372768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372768#issuecomment-2585388929
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure seems to be due to [these](https://github.com/AyatanaIndicators/ayatana-indicator-messages/blob/db8e5282f87db28de01614fae551bcdf2fa68331/tests/CMakeLists.txt#L35) [hardcoded](https://github.com/AyatanaIndicators/ayatana-indicator-messages/blob/db8e5282f87db28de01614fae551bcdf2fa68331/tests/CMakeLists.txt#L62) `-no-pie` flags for linking two of the test executables. I'll check if upstream could just drop these, as building with and without `hardeningEnable = [ "pie" ]` seems to work fine after dropping these.

Edit: Suggested in https://github.com/AyatanaIndicators/ayatana-indicator-messages/pull/39 .
