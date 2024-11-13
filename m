From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passbolt: init at 4.9.1
Date: Wed, 13 Nov 2024 23:38:19 +0000
Message-ID: <288856.c2475042638@nixpkgs.nixlore.dev>
In-Reply-To: <288856@nixpkgs.nixlore.dev>
References: <288856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288856#issuecomment-2475042638
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very WIP and not ready for review (phases are incorrectly used, some imports are unused and need to be cleaned up) still and cannot be used, there are a few errors when running `cake` (cannot run any subcommands at the moment)  and I haven't handled env variables for any initial configuration.

I left some TODO, I will try and fix later.

- [ ] Need to patch `tmp` directory/`cache` directory out of nix store into runtimeDir
- [ ] Need to patch `logs` directory out of nix store into runtimeDir
- [ ]  handle or declare bare minimally needed Env variable for initial configuration/initial testing ?

I've tried following some of the instruction here : https://www.passbolt.com/docs/hosting/install/ce/from-source/

There are some warning and errors right now :
```
warning: 2 :: mkdir(): Read-only file system on line 96 of /nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Log/Engine/FileLog.php
warning: 2 :: file_put_contents(/nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/logs/cli-error.log): Failed to open stream: No such file or directory on line 142 of /nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Log/Engine/FileLog.php
warning: 512 :: /nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/tmp/cache/persistent/ is not writable on line 430 of /nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Cache/Engine/FileEngine.php
warning: 512 :: /nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/tmp/cache/ is not writable on line 430 of /nix/store/kpy8ckvkwz38i6km18cf51fbf7qs5wbg-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Cache/Engine/FileEngine.php
<!DOCTYPE html>
<html class="passbolt no-js no-passboltplugin version" lang="en">
<head>
    <meta charset="utf-8">
    <title>Passbolt | Error</title>
    <!--

        ____                  __          ____
       / __ \____  _____ ____/ /_  ____  / / /_
      / /_/ / __ `/ ___/ ___/ __ \/ __ \/ / __/
     / ____/ /_/ (__  )__  ) /_/ / /_/ / / /_
    /_/    \__,_/____/____/_.___/\____/_/\__/

    Open source password manager for teams
    Copyright (c) Passbolt SA (https://www.passbolt.com)
    ...
```
I'm not sure if I'm using correctly the phases here.

If anyone sees that I'm doing something very wrong, please feel free to let me know.
