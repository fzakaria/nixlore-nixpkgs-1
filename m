From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92; python3Packages.tf-keras: fix dependencies
Date: Sat, 03 Aug 2024 19:09:04 +0000
Message-ID: <331179.rc1702862784@nixpkgs.nixlore.dev>
In-Reply-To: <331179.rc1699966600@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev> <331179.rc1699966600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179#discussion_r1702862784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +    substituteInPlace deepface/detectors/OpenCv.py \
> +      --replace-fail "opencv_home = cv2.__file__" "opencv_home = os.readlink(cv2.__file__)" \
> +      --replace-fail "folders = opencv_home.split(os.path.sep)[0:-1]" "folders = opencv_home.split(os.path.sep)[0:-4]" \
> +      --replace-fail "return path + \"/data/\"" "return path + \"/share/opencv4/haarcascades/\""
> +  '';
> +
> +  propagatedBuildInputs = [

I seriously doubt that this change is at the origin of your error...
