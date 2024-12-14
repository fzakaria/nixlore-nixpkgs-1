From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] schroot: init at 1.6.13-5
Date: Sat, 14 Dec 2024 06:23:13 +0000
Message-ID: <351765.c2542901358@nixpkgs.nixlore.dev>
In-Reply-To: <351765@nixpkgs.nixlore.dev>
References: <351765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351765#issuecomment-2542901358
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was just testing this PR on staging too.. and over there we have a new default boost version, causing the build to fail
```
/build/reschroot/sbuild/sbuild-chroot-config.cc: In member function 'void sbuild::chroot_config::add_config_directory(const std::string&, const std::string&)':
/build/reschroot/sbuild/sbuild-chroot-config.cc:152:22: error: 'directory_iterator' is not a member of 'boost::filesystem'; did you mean 'directory_entry'?
  152 |   boost::filesystem::directory_iterator end_iter;
      |                      ^~~~~~~~~~~~~~~~~~
      |                      directory_entry
/build/reschroot/sbuild/sbuild-chroot-config.cc:153:27: error: 'directory_iterator' is not a member of 'boost::filesystem'; did you mean 'directory_entry'?
  153 |   for (boost::filesystem::directory_iterator dirent(dirpath);
      |                           ^~~~~~~~~~~~~~~~~~
      |                           directory_entry
/build/reschroot/sbuild/sbuild-chroot-config.cc:154:8: error: 'dirent' was not declared in this scope
  154 |        dirent != end_iter;
      |        ^~~~~~
/build/reschroot/sbuild/sbuild-chroot-config.cc:154:18: error: 'end_iter' was not declared in this scope
  154 |        dirent != end_iter;
      |                  ^~~~~~~~
/build/reschroot/sbuild/sbuild-run-parts.cc: In constructor 'sbuild::run_parts::run_parts(const std::string&, bool, bool, mode_t)':
/build/reschroot/sbuild/sbuild-run-parts.cc:79:22: error: 'directory_iterator' is not a member of 'boost::filesystem'; did you mean 'directory_entry'?
   79 |   boost::filesystem::directory_iterator end_iter;
      |                      ^~~~~~~~~~~~~~~~~~
      |                      directory_entry
/build/reschroot/sbuild/sbuild-run-parts.cc:80:27: error: 'directory_iterator' is not a member of 'boost::filesystem'; did you mean 'directory_entry'?
   80 |   for (boost::filesystem::directory_iterator dirent(dirpath);
      |                           ^~~~~~~~~~~~~~~~~~
      |                           directory_entry
```
It appears the file is missing an include for `boost/filesystem/directory.hpp`
