From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 22:52:14 +0000
Message-ID: <388091.c2708521630@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#issuecomment-2708521630
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308225214.n1eDrt_Au-tX-Ipu9L4ZG5x0k5tS4i8OhdbBR9bXIws@z>

> I saw the post-quantum possibilities in NEWS previously, but the way it read to me I wasn't sure if it's suitable for inclusion by default already.

@vcunat for what it's worth, Fedora 41 and Stream 10 compile gnutls with leancrypto. ~~The new algorithms are still considered experimental and not enabled by default in their configs or upstream.~~ Update: As of May 2025, CentOS Stream 10 enables the hybrid PQ TLS groups [by default](https://gitlab.com/redhat/centos-stream/rpms/crypto-policies/-/commit/20e322ef5720fa51b6056dae87f5b2b18a406854).

The latest NEWS update also refers to leancrypto as "an interim option" because [Nettle will eventually supersede it](https://gitlab.com/gnutls/gnutls/-/merge_requests/1925):

> This adds support for leancrypto as an additional and the preferred backend for now, until Nettle gains the proper support for PQC algorithms.
