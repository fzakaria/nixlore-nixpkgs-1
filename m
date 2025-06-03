From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ente-auth: 4.3.5 -> 4.3.6
Date: Tue, 03 Jun 2025 19:25:58 +0000
Message-ID: <413174.c2936852356@nixpkgs.nixlore.dev>
In-Reply-To: <413174@nixpkgs.nixlore.dev>
References: <413174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413174#issuecomment-2936852356
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a bisect on nixpkgs, looks like the lack of 98a66261fe3523e0c2dd1f8cc03bf5304976ebf0 being on the release branch causes this. We should also backport https://github.com/NixOS/nixpkgs/pull/410933 otherwise we will run into https://github.com/NixOS/nixpkgs/issues/410925

(First bad commit on ente: https://github.com/ente-io/ente/commit/500cb9d0f2e7c0e506f05e4e0b1e8b9ad606093c, which mainly bumped some flutter deps, first bad `sentry` and `flutter_sentry` versions are [1.11.0](https://pub.dev/packages/sentry_flutter/versions/8.11.0/changelog))
