From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 02 Apr 2024 03:10:00 +0000
Message-ID: <294641.c2030994887@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2030994887
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb So I think I figured it out. Took me like 15 hours of nonstop trying everything I could to get here, so let me explain.

Out of the last 10 commits to nixpkgs related to sunshine, only 4 of them actually work, and they arent the last 4, or contiguous.

Now those 4 work great when standalone, but when ran as a service, this is what it looks like:
![image](https://github.com/NixOS/nixpkgs/assets/3742502/c5488390-88f6-49ac-a01e-fe625bb9db0e)

Took me ages to figure out, but apparently the offset of the colour space, and the image being cut in half with my right side of the monitor on the left, happens because I dont use my monitor's resolution on my phone when connectiong. If I set it to that, it works great. Im not sure why this only happens when running as a service, but by this point I am just happy I figured it out.

AV1 encoding with nvenc is fine as long as I tell it to run with CUDA.
