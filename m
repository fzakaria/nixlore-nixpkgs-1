From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: 1.30.3 -> 2.1.0
Date: Sun, 11 May 2025 09:57:16 +0000
Message-ID: <405002.c2869663611@nixpkgs.nixlore.dev>
In-Reply-To: <405002@nixpkgs.nixlore.dev>
References: <405002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405002#issuecomment-2869663611
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the current state of dependencies, it would be prudent to keep both v1 and v2 of mongoc.

### Status

- mongocxx has been updated to work with libmongoc 2.0.0, but it has not been released yet.
- libmongocrypt, open5gs, and rsyslog require libmongoc-1.0.
- n8n depends on libmongocrypt.

### Solution

- Retain libmongoc latest v1 version (1.30.3), rename the derivation as mongoc_1
- Add libmongoc v2 (2.0.1 directly or 2.0.0 and then update it) as mongoc_2
- (Optional) Keep one of the packages as the "default" mongoc version.
