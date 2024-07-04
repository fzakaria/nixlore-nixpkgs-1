From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaleido: init at 0.2.1
Date: Thu, 04 Jul 2024 13:36:35 +0000
Message-ID: <324363.c2209015782@nixpkgs.nixlore.dev>
In-Reply-To: <324363@nixpkgs.nixlore.dev>
References: <324363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324363#issuecomment-2209015782
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is approach is apparently not working:
```
✗ nix run .#kaleido
[0704/153434.050882:WARNING:resource_bundle.cc(431)] locale_file_path.empty() for locale 
[0704/153434.058678:WARNING:resource_bundle.cc(431)] locale_file_path.empty() for locale 
[0704/153434.058834:WARNING:resource_bundle.cc(431)] locale_file_path.empty() for locale 
{"code": 1, "message": "No Scope Specified", "result": null, "version": ""}
[0100/000000.066060:ERROR:zygote_linux.cc(607)] Zygote could not fork: process_type gpu-process numfds 3 child_pid -1
[0100/000000.066140:ERROR:zygote_linux.cc(639)] write: Broken pipe (32)
```

Maybe injecting the kaleido source files in our `chromium` derivation could do it.
I do not have the time to work on those more advanced paths and will then chose this PR.

If someone wants to get this done, please feel free to take over my patches (if needed) and go from there.
