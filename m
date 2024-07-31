From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Wed, 31 Jul 2024 05:15:10 +0000
Message-ID: <326406.c2259687587@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2259687587
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to use the `12.3` apple_sdk in a python package by replacing `darwin.apple_sdk.frameworks` with `darwin.apple_sdk_12_3.frameworks` for `Cocoa`. Unfortunatly I got an error: 
```
/nix/store/cnadxdgni5j0kavkis3q32wb1l7vsdnq-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h:12:9: fatal error: 'CloudKit/CKDatabase.h' file not found
```
~Do you have an idea?~ Fixed by manually adding `CloudKit` to the `buildInputs`

Now I'm getting the following error:
```
/nix/store/izq09jq3hyh53y2ha8x3hn7bfhivz6w5-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
```
Maybe you have an idea?
