From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre-web doesn't work
Date: Tue, 24 Oct 2023 15:11:02 +0000
Message-ID: <262996.c1777448517@nixpkgs.nixlore.dev>
In-Reply-To: <262996@nixpkgs.nixlore.dev>
References: <262996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262996#issuecomment-1777448517
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using NixOS, I'd recommend you use the calibre-web module instead. However, that doesn't mean we shouldn't fix the package.

According to the stack trace, this was the function that failed: https://github.com/janeczku/calibre-web/blob/3d07efbb4f67cd43c9dd7fd6f06b4499a40773ac/cps/ub.py#L834

Moving through some abstraction layers, it seems to come down to the lines in https://github.com/janeczku/calibre-web/blob/3d07efbb4f67cd43c9dd7fd6f06b4499a40773ac/cps/constants.py

```python
# if installed via pip this variable is set to true (empty file with name .HOMEDIR present)
HOME_CONFIG = os.path.isfile(os.path.join(os.path.dirname(os.path.abspath(__file__)), '.HOMEDIR'))

[...]

# Base dir is parent of current file, necessary if called from different folder
BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), os.pardir))

[...]

if HOME_CONFIG:
    home_dir = os.path.join(os.path.expanduser("~"), ".calibre-web")
    if not os.path.exists(home_dir):
        os.makedirs(home_dir)
    CONFIG_DIR = os.environ.get('CALIBRE_DBPATH', home_dir)
else:
    CONFIG_DIR = os.environ.get('CALIBRE_DBPATH', BASE_DIR)
```

I'm not entirely sure what's the best action to take here. Maybe we should just create the `.HOMEDIR` file during packaging? It's at least better than having it try writing to the nix store by default.
