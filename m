From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Sat, 20 Jan 2024 23:23:44 +0000
Message-ID: <279927.c1902384165@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1902384165
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing a bit more research today I've concluded that 

### Working fine
```
dlib
openturns
php81Extensions.pdlib
php82Extensions.pdlib
php83Extensions.pdlib
python311Packages.dlib
python311Packages.dlib.dist
python311Packages.openturns
python312Packages.dlib
python312Packages.dlib.dist
```

### Broken by fix when run with {config.cudaSupport = true;}
```
python311Packages.face-recognition
python311Packages.face-recognition.dist
```

### Broken before this pr with and without {config.cudaSupport = true;}
```
python312Packages.openturns
python312Packages.face-recognition
python312Packages.face-recognition.dist
```

The error `python311Packages.face-recognition` gets is 
![Screenshot_20240120_231559](https://github.com/NixOS/nixpkgs/assets/67549526/bf4027bb-baf1-4e50-a98c-b62fcd899bcb)
which sounds like it's either missing or has the wrong cuda dependency while testing. I had a look into trying to fix it but I'm not very familiar with how the python packaging works and didn't get very far. 

Seeing that `python311Packages.face-recognition` was arguably already broken because when run with CUDA it wasn't actually using  it, would it be insane to suggest we merge this PR anyway and flag it as broken because it seems like quite a few people are waiting on this fix?

Would appreciate your input @SomeoneSerge, thanks!
