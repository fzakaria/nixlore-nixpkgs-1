From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Thu, 14 Nov 2024 18:24:10 +0000
Message-ID: <291445.c2477125089@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2477125089
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to the original issue, I was trying earlier versions and found out packet tracer 8.0.0 segfaults on master while it's trying to verify the script modules, on later versions (tested with 8.2.0 and above) instead of segfaulting it shows the "Required script modules do not appear to be running" message box.
Backtrace of the segfault:
```
(gdb) bt
#0  0x00007ffff7d97bd8 in RSA_verify () from /nix/store/hy7smyyd58g1fwzz0p7klhblgjqzwksg-ciscoPacketTracer8-8.0.0/opt/pt/bin/libcrypto.so.1.1
#1  0x00007ffff7d95ebd in pkey_rsa_verify () from /nix/store/hy7smyyd58g1fwzz0p7klhblgjqzwksg-ciscoPacketTracer8-8.0.0/opt/pt/bin/libcrypto.so.1.1
#2  0x00007ffff7d46d9c in EVP_VerifyFinal () from /nix/store/hy7smyyd58g1fwzz0p7klhblgjqzwksg-ciscoPacketTracer8-8.0.0/opt/pt/bin/libcrypto.so.1.1
#3  0x0000555557a7f4a7 in Ipc::CCep::verifySignature(char const*, unsigned int) ()
#4  0x0000555557e88fcd in CScriptModule::deserialize(QDomNode&) ()
#5  0x0000555557ea67fd in CScriptModuleManager::readScriptModuleFromFile(QString const&) ()
#6  0x0000555557ea6cfa in CScriptModuleManager::addScriptModuleFromFile(QString const&) ()
#7  0x0000555558aa9e2d in oldMain(int, char**) ()
#8  0x0000555558ab7f5e in main ()
```

Then I checked out earlier versions of the derivation, and I found out 2920b6fc16a9ed5d51429e94238b28306ceda79e introduced this bug. On the previous commit script modules have signatures and are loaded, no error messages!

![2024-11-14_19-22](https://github.com/user-attachments/assets/631ffc06-2a75-449c-ba88-bb1c79867965)
