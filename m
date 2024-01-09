From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-image: 0.21.0 -> 0.22.0
Date: Tue, 09 Jan 2024 23:50:54 +0000
Message-ID: <279415.c1883973315@nixpkgs.nixlore.dev>
In-Reply-To: <279415@nixpkgs.nixlore.dev>
References: <279415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279415#issuecomment-1883973315
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures, macos 12 x86_64 & nixos x86_64.

FWIW on macos 12 x86_64 I get one failure in the test suite:

```
_______________________ test_ellipse_parameter_stability _______________________

    def test_ellipse_parameter_stability():
        """The fit should be modified so that a > b
        """

        for angle in np.arange(0, 180 + 1, 1):
            # generate rotation matrix
            theta = np.deg2rad(angle)
            c = np.cos(theta)
            s = np.sin(theta)
            R = np.array([
                [c, -s],
                [s, c]]
            )

            # generate points on ellipse
            t = np.linspace(0, 2 * np.pi, 20)
            a = 100
            b = 50
            points = np.array([a * np.cos(t), b * np.sin(t)])
            points = R @ points

            # fit model to points
            ellipse_model = EllipseModel()
            ellipse_model.estimate(points.T)
            _, _, a_prime, b_prime, theta_prime = ellipse_model.params

>           assert_almost_equal(theta_prime, theta)

/nix/store/isqh08lghpz68jzi5g56wxp8n7qaydvg-python3.11-scikit-image-0.22.0/lib/python3.11/site-packages/skimage/measure/tests/test_fit.py:247:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (0.7853981633974483, 2.356194490192345), kwds = {}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError: 
E           Arrays are not almost equal to 7 decimals
E            ACTUAL: 0.7853981633974483
E            DESIRED: 2.356194490192345

/nix/store/rfqs6lmm832yp3aqihsjdfvvs0wvr1a5-python3-3.11.6/lib/python3.11/contextlib.py:81: AssertionError
```

...but that's one fewer than I get with 0.21.0 on the same system.
