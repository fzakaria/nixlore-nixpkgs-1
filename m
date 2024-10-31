From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Thu, 31 Oct 2024 08:00:46 +0000
Message-ID: <350966.c2449262635@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2449262635
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the first launch, I logged in to my Microsoft account and after a bunch of "loading xxx", I got this:

![image](https://github.com/user-attachments/assets/740ecc85-15f0-41a7-909b-7bfbbaa23c40)

and command line output:
```
[31-10-2024 15:46:23] DEBUG - refresh_and_get_device_token
[31-10-2024 15:46:23] DEBUG - oauth_token                                                                          
[31-10-2024 15:46:23] DEBUG - starting new connection: https://login.live.com/
[31-10-2024 15:46:23] INFO - Window destroyed, quitting application
Unhandled network process message 'NetworkStorageManager_DisconnectFromStorageArea'
Unhandled network process message 'NetworkStorageManager_DisconnectFromStorageArea'
Unhandled network process message 'NetworkStorageManager_DisconnectFromStorageArea'
[31-10-2024 15:46:26] DEBUG - sisu_authorize                                                                       
[31-10-2024 15:46:26] DEBUG - xsts_authorize                                                                       
[31-10-2024 15:46:26] DEBUG - starting new connection: https://xsts.auth.xboxlive.com/
[31-10-2024 15:46:28] DEBUG - minecraft_token                                                                      
[31-10-2024 15:46:28] DEBUG - starting new connection: https://api.minecraftservices.com/
[31-10-2024 15:46:31] DEBUG - minecraft_entitlements                                                               
[31-10-2024 15:46:31] DEBUG - minecraft_profile                                                                    
[31-10-2024 15:46:32] DEBUG - Refreshing NoRisk Token                                                              
[31-10-2024 15:46:32] INFO - URL: https://api.norisk.gg/api/v1/launcher/auth/validate
[31-10-2024 15:46:33] DEBUG - After Microsoft Auth: Error Fetching NoRiskClient Token Error { raw: AnyhowError(HTTP
 status client error (403 Forbidden) for url (https://api.norisk.gg/api/v1/launcher/auth/validate?uuid=)), source: 
AnyhowError(HTTP status client error (403 Forbidden) for url (https://api.norisk.gg/api/v1/launcher/auth/validate?u
uid=)) }                    
[31-10-2024 15:46:33] INFO - Microsoft Auth Result: {"id":"<removed>","username":"<removed>","access_token":"<removed>","refresh_token":"<removed>","expires":"2024-11-01T07:46:24Z","norisk_credentials":{"produ
ction":null,"experimental":null}}
[31-10-2024 15:46:33] INFO - Default User Was Updated.                                                             
thread 'tokio-runtime-worker' panicked at src/minecraft/minecraft_auth.rs:522:77:
called `Result::unwrap()` on an `Err` value: NoCredentialsError
thread 'tokio-runtime-worker' panicked at src/minecraft/minecraft_auth.rs:522:77:
called `Result::unwrap()` on an `Err` value: NoCredentialsError
thread 'tokio-runtime-worker' panicked at src/minecraft/minecraft_auth.rs:522:77:
called `Result::unwrap()` on an `Err` value: NoCredentialsError
[31-10-2024 15:46:42] ERROR - invalid args `branch` for command `check_for_new_branch`: command check_for_new_branc
h missing required key branch
[31-10-2024 15:46:56] INFO - Window destroyed, quitting application
```
Then on the second launch, I got a white screen with nothing on it, and:
```
[31-10-2024 15:46:57] INFO - URL: https://api.norisk.gg/api/v1/core/online
[31-10-2024 15:46:57] INFO - IsClientRunning is false
thread 'tokio-runtime-worker' panicked at src/minecraft/minecraft_auth.rs:522:77:
called `Result::unwrap()` on an `Err` value: NoCredentialsError
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread 'tokio-runtime-worker' panicked at src/minecraft/minecraft_auth.rs:522:77:
called `Result::unwrap()` on an `Err` value: NoCredentialsError
[31-10-2024 15:46:57] DEBUG - starting new connection: https://api.norisk.gg/
[31-10-2024 15:46:59] INFO - URL: https://api.norisk.gg/api/v1/launcher/online
[31-10-2024 15:46:59] INFO - Core API online state: true, Launcher API online state: true
[31-10-2024 15:46:59] INFO - API is online!
thread 'tokio-runtime-worker' panicked at src/app/gui.rs:1298:89:
called `Result::unwrap()` on an `Err` value: No such file or directory (os error 2)
[31-10-2024 15:51:51] INFO - Window destroyed, quitting application
```
Which looks like this issue: https://github.com/NoRiskClient/noriskclient-launcher/issues/69
