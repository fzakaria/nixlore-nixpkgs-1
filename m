From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad
Date: Fri, 27 Dec 2024 03:27:31 +0000
Message-ID: <368421.c2563275457@nixpkgs.nixlore.dev>
In-Reply-To: <368421@nixpkgs.nixlore.dev>
References: <368421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368421#issuecomment-2563275457
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke from updating `boost` to 1.85: <https://www.boost.org/users/history/version_1_85_0.html>

> Removed APIs that were previously declared deprecated. In particular, path and recursive_directory_iterator member functions, is_regular, copy_directory, symbolic_link_exists, complete, copy_option, symlink_option, as well as boost/filesystem/convenience.hpp and boost/filesystem/path_traits.hpp headers were removed.

According to this SO answer <https://stackoverflow.com/a/37899472> `is_regular` and `is_regular_file` are the same.

This build failure can be fixed by pinning boost, or by patching the function call.

I opened a PR to patch the function since that seems like the lesser of two evils: #368477
