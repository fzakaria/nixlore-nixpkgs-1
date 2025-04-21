From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/strings:_Zero=E2=80=90pad_hex_digits_in_esc?= =?utf-8?q?apeC?=
Date: Mon, 21 Apr 2025 11:37:20 +0000
Message-ID: <399722.c2818239823@nixpkgs.nixlore.dev>
In-Reply-To: <399722@nixpkgs.nixlore.dev>
References: <399722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399722#issuecomment-2818239823
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the latest public draft of the [C language standard](https://www.open-std.org/jtc1/sc22/wg14/www/docs/n3096.pdf), page 65, item 7, the escape sequence is the longest sequence of characters that can constitute the escape sequence. For ASCII this limits the sequence length to two hexadecimal digits, making a sequence zero‐padded to two digits unambiguous. Other (C character or string literal) character encodings might allow for longer sequences, again permitting ambiguity.

systemd always uses two‐digit sequences.
