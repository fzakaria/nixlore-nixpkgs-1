From: "trev-dev" <trev-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Sat, 27 Jan 2024 05:13:22 +0000
Message-ID: <279285.c1913000304@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1913000304
X-GitHub-Login: trev-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @huantianad Thank you for your consideration and making that change. That looks good to me!
> > @B1kku That could work but I don't know if there is much value, since you can easily wrap the package with your own arguments:
> > ```nix
> > myJdtls = pkgs.writeShellScriptBin "jdtls" ''
> >   ${pkgs.jdt-language-server}/bin/jdtls \
> >     --jvm-arg "-javaagent:${pkgs.lombok}/share/java/lombok.jar" \
> >     --jvm-arg "-someotherarg" \
> >     --jvm-arg "-etc"
> > '';
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > What do you think?
> 
> Yeah that works too, I'll use that instead. Thanks!

For anybody as lost and confused as I was, here's what worked for me in with nvim-jdtls.  It gets passed to my neovim configuration as the server command:

```nix
let jdtls = pkgs.writeShellScriptBin "jdtls" ''
    ${pkgs.jdt-language-server}/bin/jdtls \
    --jvm-arg=-javaagent:${pkgs.lombok}/share/java/lombok.jar
  '';
in ''
(A bunch of Lua for java files)
''
```
