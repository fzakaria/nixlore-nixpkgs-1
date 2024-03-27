From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Wed, 27 Mar 2024 15:32:12 +0000
Message-ID: <276937.c2023073040@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#issuecomment-2023073040
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any resource what I need to do to package that stuff? I never had a desktop environment so I usually don't see that stuff missing

No Problem, I don't know about a resource / haven't found one quickly looking over. My knowledge is mostly from exploring nixpkgs/meetups/conferences 🙏🏻 

I've had a short look and will explain how I proceeded as explanation maybe that helps you out:
1. I installed it as package via home-manager and noticed it not showing up in the app drawer
2. Checked if the source-repo has desktop-file and if it is referenced somewhere
3. Checkced the desktop-file for need to patch paths e.g. if Exec is a absolute path or in our case icon is wrong for NixOS
4. Checked the icon-file / size if it makes sense for hi-res monitors to provide multiple sizes (only worth when available at least 256/512 I would say) - might be not used by all desktop-envs the same (there is also the scalable with the original logo-file)
5. Looked up different parts of what I needed in nixpkgs searching through code and adjusted it

I've ended up with this now:
```
{ lib
, fetchFromGitHub
, imagemagick
, python3Packages
, wrapGAppsHook
, qt5
}:

python3Packages.buildPythonApplication rec {
  pname = "buttermanager";
  version = "2.5.1";

  format = "pyproject";

  src = fetchFromGitHub {
    owner = "egara";
    repo = pname;
    rev = version;
    hash = "sha256-MLYJt7OMYlTFk8FCAlZJ1RGlFFXKfeAthWGp4JN+PfY=";
  };

  propagatedBuildInputs = with python3Packages; [
    pyqt5
    pyyaml
    sip
    tkinter
    setuptools
  ];

  nativeBuildInputs = [ imagemagick wrapGAppsHook qt5.wrapQtAppsHook ];

  dontWrapQtApps = true;
  dontWrapGApps = true;
  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" "\${gappsWrapperArgs[@]}"];

  postInstall = ''
    substituteInPlace packaging/${pname}.desktop \
      --replace-fail /opt/buttermanager/gui/${pname}.svg ${pname}

    install -Dm555 packaging/${pname}.desktop -t $out/share/applications
    install -Dm555 packaging/${pname}.svg $out/share/icons/hicolor/scalable/apps/pianoteq.svg

    for size in 16 32 48 64 96 128 256 512 1024; do
      dir=$out/share/icons/hicolor/"$size"x"$size"/apps
      mkdir -p $dir
      convert -background none -resize "$size"x"$size" packaging/${pname}.svg $dir/${pname}.png
    done
  '';

  meta = with lib; {
    description = "Btrfs tool for managing snapshots, balancing filesystems and upgrading the system safetly";
    homepage = "https://github.com/egara/buttermanager";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ t4ccer ];
    mainProgram = pname;
  };
}
```

Please note I've replaced the repeat use of pname with variables as well, was mentioned to me at review at some point not sure if it's required/still best-practice?

-----

I've had issues with very small font which are fixed with >= 2.5.0 by setting font-size-incrementalism in settings:
![Screenshot from 2024-03-27 16-25-09](https://github.com/NixOS/nixpkgs/assets/17243347/7c7b5d83-ac55-4972-ac19-2e90ba57cf90)
