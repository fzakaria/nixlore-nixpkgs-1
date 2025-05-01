From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Thu, 01 May 2025 14:21:12 +0000
Message-ID: <403098.c2844935869@nixpkgs.nixlore.dev>
In-Reply-To: <403098@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#issuecomment-2844935869
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digged a little, on aarch64-darwin platform, the program segfault at this line
https://github.com/firedrakeproject/libsupermesh/blob/09af7c9a3beefc715fbdc23e46fdc96da8169ff6/src/tests/test_parallel_p1_inner_product_2d.F90#L164
when using a mutable variable field_b in defining the subroutine pack_data_b.

I think this failure is compiler related and limited in test source, we can disable test on aarch64-darwin platform and still mark libsupermesh functional on aarch64-darwin
