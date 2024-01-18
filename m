From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird fails to launch in unstable branch
Date: Thu, 18 Jan 2024 17:36:23 +0000
Message-ID: <281827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281827
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Thunderbird doesn't launch on nixos-unstable revision 842d9d80cfd4560648c785f8a4e6f3b096790e19. However, if I go back to 23.11, this works fine. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch thunderbird via CLI

### Expected behavior

Expected thunderbird to launch

### Additional context
Things I did:

- Launch Thunderbird via CLI
	- Error Logs
	  ```
	  ExceptionHandler::GenerateDump cloned child 32636                                                                                                                                                       
	  ExceptionHandler::SendContinueSignalToChild sent continue signal to child                                                                                                                               
	  ExceptionHandler::WaitForContinueSignal waiting for continue signal..

 	  ```
- Click "Tell Mozilla about this crash so they can fix it"
	- After a bit of waiting, get this error
	  ```
  	  Failed to open curl lib from binary, use libcurl.so instead
	  ```
	- Thunderbird still says that it sucessfully sent the report

Also, I deleted ~/.thunderbird, and the same crash happens. Again, 23.11 works fine. 

Running in safe mode, doing the two checkboxes (each permuatation) also crashes with the same errors. However, continue in troubleshoot mode works. Not sure how to troubleshoot further tbh. 


### Notify maintainers
@lovesegfault @pierron @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                          
 - system: `"x86_64-linux"`                                                                                                                                                                             
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.20240115.b8dd8be`                                                                                                                                
 - multi-user?: `yes`                                                                                                                                                                                   
 - sandbox: `yes`                                                                                                                                                                                       
 - version: `nix-env (Nix) 2.18.1`                                                                                                                                                                      
 - channels(root): `"nixos-22.11"`                                                                                                                                                                      
 - nixpkgs: `/nix/store/yy19v2dwb8ldphvia9smajvwv3ycx2c1-source`  
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281827
