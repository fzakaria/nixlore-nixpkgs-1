From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Tracy_0.11.1_=E2=86=92_0.12.1?=
Date: Tue, 17 Jun 2025 13:58:46 +0000
Message-ID: <417177.c2980498052@nixpkgs.nixlore.dev>
In-Reply-To: <417177@nixpkgs.nixlore.dev>
References: <417177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417177#issuecomment-2980498052
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get tracy building (well, im currently getting a compile error, but i managed to get the CPM stuff working as far as i can see), by 
 * passing  `-DCPM_SOURCE_CACHE=/build/source/cpm_source_cache` to cmake
 * in `postUnpack` create a source cache directory by fetching the dependencies specified via cpm into a path that looks like `/build/source/cpm_source_cache/[DEPENDENCY_NAME]/[WEIRD_CPM_HASH]`
 * Removing the check for a git executable in `CPM.cmake:9` via a patch.

Here's what i managed to do so far - i thought i'd share, maybe that helps!
https://gist.github.com/MonaMayrhofer/135a3b86038eb70a71dca0dc652bcb90
