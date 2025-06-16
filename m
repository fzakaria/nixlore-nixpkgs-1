From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Mon, 16 Jun 2025 10:18:39 +0000
Message-ID: <417079.c2975969330@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#issuecomment-2975969330
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried, but the internet connection in our lab is not stable enough for a long build.

The internet connection is probably not the bottleneck, but rather the fact every `pytestCheckHook` using package will require a rebuild.

To test this efficiently, you  could create a copy `pytestCheckHookTmp`, with your changes, and test it for `dtw-python` for example, where it replaces the `pytestCheckHook` in `nativeCheckInputs`.
