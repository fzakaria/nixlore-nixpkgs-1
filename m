From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 10 Dec 2024 22:52:44 +0000
Message-ID: <356831.c2533133754@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#issuecomment-2533133754
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a new version that _should_ allow installation from an ISO. But I can't test it as I don't have access to an ISO... Something like this should work:

```
matlab.overrideAttrs (attrs: {
  version = "R2024aU2";
  src = requireFile {
      name = "R2024a_Update_2_Linux.iso";
      url = "https://mathworks.com/products/matlab.html";
      hash = "sha256-Is6cdF49ec6tHjvmUQrCcpmCVMDjaeDq9IJXPh9A5Q0=";
    };
})
```

The fetcher works nicely too:

```
matlab.overrideAttrs (attrs: {
  src = fetchFromMPM {
    release = "R2024b";
    update = 1;
    extra-products = [
      "Econometrics_Toolbox"
      "Global_Optimization_Toolbox"
      "Mapping_Toolbox"
      "Optimization_Toolbox"
      "Parallel_Computing_Toolbox"
      "Statistics_and_Machine_Learning_Toolbox"
    ];
    hash = "sha256-pihdXo7+sa4id2z5Ou5QXbdx682eviOqQON04LKhrsk=";
  };
})
```
