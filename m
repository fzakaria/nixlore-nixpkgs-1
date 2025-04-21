From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/strings:_Zero=E2=80=90pad_hex_digits_in_esc?= =?utf-8?q?apeC?=
Date: Mon, 21 Apr 2025 14:39:05 +0000
Message-ID: <399722.c2818605037@nixpkgs.nixlore.dev>
In-Reply-To: <399722@nixpkgs.nixlore.dev>
References: <399722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399722#issuecomment-2818605037
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this an objection @illdefined? And if this is an objection, can you suggest a better implementation?

Not an objection. Zero-padding to two digits is the best we can do, but it might still result in ambiguity when the escaped string is used in C code under certain conditions. I have yet to research whether this only applies to explicit multi-byte string literals or also affects default literals, but I'll probably just open another PR to document this ambiguity. I believe that there is little we can do about it in the implementation.
