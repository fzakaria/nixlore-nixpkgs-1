From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix unreproducible builds by compiling .pyc files in the build phase
Date: Wed, 02 Apr 2025 19:45:33 +0000
Message-ID: <395486.c2773564683@nixpkgs.nixlore.dev>
In-Reply-To: <395486@nixpkgs.nixlore.dev>
References: <395486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395486#issuecomment-2773564683
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof so I did go deeper into this and here's what I learned 

Running `find` I get:
```sh
...
./src/python/__init__.py
./src/python/bytesize.py
```
which confirms the Python files are in `./src/python/` during build. So I adjusted the postBuild using the appropriate paths and it compiled successfully. Then I decided to test for reproducibility (moment of truth :), and boom! I was back to the initial `moddate` issue, which could only mean one thing (`.pyc` files were being generated in the pythonImportPhase again!). 
Then I realised the default install phase wasn't copying the compiled `.pyc` files to the output, so I decided to write a custom install phase and copied the compiled files to the output myself :). 
```nix
postBuild = ''
    echo "Current directory: $(pwd) ---------!!!!!!!!!!!----------------------"
    # Modify the Python file in the build directory
    substituteInPlace ./src/python/bytesize.py \
      --replace-fail 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"
    
    # Pre-compile Python files in the build directory
    ${python3Packages.python.interpreter} -m compileall ./src/python
  '';

  installPhase = ''
    make install
    
    mkdir -p $out/${python3Packages.python.sitePackages}/bytesize
    
    cp -r ./src/python/*.py $out/${python3Packages.python.sitePackages}/bytesize/
    
    if [ -d ./src/python/__pycache__ ]; then
      mkdir -p $out/${python3Packages.python.sitePackages}/bytesize/__pycache__
      cp -r ./src/python/__pycache__/* $out/${python3Packages.python.sitePackages}/bytesize/__pycache__/
    fi
  '';
```
Thanks for giving me the opportunity to explore this further. I learned more about nix phases today! 
Also will you like me to make this changes in my current pr or we should stick with postInstall?. The latter feels cleaner to me. :)
