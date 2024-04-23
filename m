From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Tue, 23 Apr 2024 13:28:44 +0000
Message-ID: <286496.c2072327019@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#issuecomment-2072327019
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @edmundmiller 
thanks for your work here. I tried to run `nf-core create` and run into this error:

![image](https://github.com/NixOS/nixpkgs/assets/58295931/74bc50b6-3351-4328-b8b4-a33c61fe4218)

I checked the code and this is likely simply due to the fact the the nix-based version will not have the "right" permissions in the store. But this code [here](https://github.com/nf-core/tools/blob/master/nf_core/create.py#L345-L347) assumes this.

Using the code snippet below (with `pkgs.nf-core.overrideAttrs()`), I was able to get `nf-core create` to run through. I don't think this is the way this should be done in the end but I nevertheless wanted to share this with you.
```nix
    postPatch = ''
      file=nf_core/create.py
      for line in "# Mirror file permissions" "template_stat = os.stat(template_fn_path)" "os.chmod(output_path, template_stat.st_mode)"; do
        sed -i "/$line/d" $file
      done
    '';
```

I'm not sure what a clean solution would be in the end. Probably not using `sed`, possibly a patch. But then also, I'm not sure whether it is problematic that the "true" file permissions are not available anymore.

For testing:
```bash
nf-core create --name workflow --author "" --description ""

```
